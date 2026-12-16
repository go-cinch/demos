package app

import (
	"auth/internal/common/pagination"
	"auth/internal/infra/db/dbtest"
	"auth/internal/modules"
	"auth/internal/modules/localization"
	"auth/internal/modules/metadata"
	"auth/internal/modules/msg"
	"context"
	"go.opentelemetry.io/otel"
	sdktrace "go.opentelemetry.io/otel/sdk/trace"
	"go.opentelemetry.io/otel/sdk/trace/tracetest"
	"net/http"
	"testing"
	"time"
)

func TestRunStartsAndStopsRiverWorkers(t *testing.T) {
	store := dbtest.Open(t)
	recorder := tracetest.NewSpanRecorder()
	provider := sdktrace.NewTracerProvider(sdktrace.WithSpanProcessor(recorder))
	previous := otel.GetTracerProvider()
	otel.SetTracerProvider(provider)
	t.Cleanup(func() {
		otel.SetTracerProvider(previous)
		_ = provider.Shutdown(context.Background())
	})
	limits, _ := pagination.New(100, 100)
	msgModule := msg.New(store, limits)
	msgModule.SetExpireStatusInterval(24 * time.Hour)
	application := &Application{
		server:       &http.Server{Addr: "127.0.0.1:0", Handler: http.NotFoundHandler()},
		db:           store,
		msgModule:    msgModule,
		riverModules: []modules.RiverModule{msgModule},
	}
	ctx, cancel := context.WithCancel(t.Context())
	defer cancel()
	done := make(chan error, 1)
	go func() { done <- application.Run(ctx) }()

	deadline := time.Now().Add(10 * time.Second)
	for time.Now().Before(deadline) {
		var completed int
		if err := store.DB.QueryRow(t.Context(), `SELECT count(*) FROM river_job WHERE kind = 'msg_expire_status' AND state = 'completed'`).Scan(&completed); err == nil && completed > 0 {
			break
		}
		time.Sleep(20 * time.Millisecond)
	}
	cancel()
	select {
	case err := <-done:
		if err != nil {
			t.Fatal(err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("river workers did not stop")
	}
	var completed int
	if err := store.DB.QueryRow(t.Context(), `SELECT count(*) FROM river_job WHERE kind = 'msg_expire_status' AND state = 'completed'`).Scan(&completed); err != nil || completed == 0 {
		t.Fatalf("expected completed msg_expire_status River job, got %d (err=%v)", completed, err)
	}
	var sawRiverSpan bool
	for _, span := range recorder.Ended() {
		if span.Name() == "river.work msg_expire_status" {
			sawRiverSpan = true
		}
	}
	if !sawRiverSpan {
		t.Fatalf("expected river.work msg_expire_status span, got %#v", recorder.Ended())
	}
}

func TestRunLocalizationRefreshInterval(t *testing.T) {
	for _, interval := range []time.Duration{0, 15 * time.Millisecond} {
		t.Run(interval.String(), func(t *testing.T) {
			store := dbtest.Open(t)
			recorder := tracetest.NewSpanRecorder()
			provider := sdktrace.NewTracerProvider(sdktrace.WithSpanProcessor(recorder))
			previous := otel.GetTracerProvider()
			otel.SetTracerProvider(provider)
			t.Cleanup(func() {
				otel.SetTracerProvider(previous)
				_ = provider.Shutdown(context.Background())
			})
			loc := localization.New()
			module, err := metadata.New(store, loc)
			if err != nil {
				t.Fatal(err)
			}
			if err := module.LoadLocalization(t.Context()); err != nil {
				t.Fatal(err)
			}
			// Mutate t_system_metadata directly in SQL to verify polling picks up out-of-band updates.
			dbtest.Exec(t, store, `UPDATE t_system_metadata SET default_locale='en-US', revision=revision+1 WHERE id=1`)
			application := &Application{
				server:                  &http.Server{Addr: "127.0.0.1:0", Handler: http.NotFoundHandler()},
				metadataModule:          module,
				metadataRefreshInterval: interval,
			}
			ctx, cancel := context.WithCancel(t.Context())
			defer cancel()
			done := make(chan error, 1)
			go func() { done <- application.Run(ctx) }()
			if interval > 0 {
				deadline := time.Now().Add(2 * time.Second)
				for time.Now().Before(deadline) {
					if loc.DefaultLocale() == "en-US" {
						break
					}
					time.Sleep(10 * time.Millisecond)
				}
				if loc.DefaultLocale() != "en-US" {
					cancel()
					<-done
					t.Fatalf("configured interval did not refresh default locale, got %q", loc.DefaultLocale())
				}
			} else {
				time.Sleep(50 * time.Millisecond)
				if loc.DefaultLocale() == "en-US" {
					cancel()
					<-done
					t.Fatal("zero interval must disable polling")
				}
			}
			cancel()
			if err := <-done; err != nil {
				t.Fatal(err)
			}
			if interval > 0 {
				var sawRefreshSpan bool
				for _, span := range recorder.Ended() {
					if span.Name() == "refresh_localization" {
						sawRefreshSpan = true
					}
				}
				if !sawRefreshSpan {
					t.Fatalf("expected refresh_localization worker span, got %#v", recorder.Ended())
				}
			}
		})
	}
}
