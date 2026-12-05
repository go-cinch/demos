package db

import (
	"context"
	"errors"
	"fmt"
	"log/slog"
	"math"
	"strings"
	"time"

	"auth/internal/common/config"
	"auth/internal/common/redact"
	"github.com/exaring/otelpgx"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"
)

const postgresDriver = "pgx"

type SQLExecutor interface {
	Exec(ctx context.Context, sql string, arguments ...any) (pgconn.CommandTag, error)
	Query(ctx context.Context, sql string, args ...any) (pgx.Rows, error)
	QueryRow(ctx context.Context, sql string, args ...any) pgx.Row
}

type Pool interface {
	SQLExecutor
	Begin(ctx context.Context) (pgx.Tx, error)
	Ping(ctx context.Context) error
	Close()
}

type Store struct {
	DB Pool
}

func (s *Store) Ping(ctx context.Context) error {
	return s.DB.Ping(ctx)
}

func New(ctx context.Context, cfg *config.Config) (*Store, func(), error) {
	logger := slog.Default()
	dsn := strings.TrimSpace(cfg.Database.DSN)
	if dsn == "" {
		return nil, nil, errors.New("database dsn is required")
	}
	// Validate before opening a connection. A parser error may contain fragments of
	// malformed credentials; do not wrap it where startup logging can unwrap it.
	poolCfg, err := pgxpool.ParseConfig(dsn)
	if err != nil {
		return nil, nil, errors.New("invalid database dsn")
	}
	if cfg.Tracer.Enabled {
		poolCfg.ConnConfig.Tracer = newTracer()
	}
	if cfg.Database.MaxOpenConns > 0 {
		poolCfg.MaxConns = clampPoolConns(cfg.Database.MaxOpenConns)
	}
	if cfg.Database.MaxIdleConns > 0 {
		idle := clampPoolConns(cfg.Database.MaxIdleConns)
		if poolCfg.MaxConns > 0 && idle > poolCfg.MaxConns {
			idle = poolCfg.MaxConns
		}
		poolCfg.MinIdleConns = idle
	}
	if cfg.Database.ConnMaxLifetime > 0 {
		poolCfg.MaxConnLifetime = cfg.Database.ConnMaxLifetime
	}

	pool, err := pgxpool.NewWithConfig(ctx, poolCfg)
	if err != nil {
		return nil, nil, fmt.Errorf("open database: %w", err)
	}

	pingCtx, cancel := context.WithTimeout(ctx, 10*time.Second)
	defer cancel()
	pingErr := pool.Ping(pingCtx)
	if pingErr != nil && cfg.Database.AutoCreate && isMissingDatabase(pingErr) {
		if err := createDatabase(pingCtx, dsn); err != nil {
			pool.Close()
			return nil, nil, err
		}
		pingErr = pool.Ping(pingCtx)
	}
	if pingErr != nil {
		pool.Close()
		return nil, nil, databaseConnectionError(pingErr, dsn)
	}

	if cfg.Database.Migrate {
		if err := MigrateUp(ctx, pool); err != nil {
			pool.Close()
			return nil, nil, err
		}
	}

	cleanup := func() {
		pool.Close()
	}
	loggedDSN := redact.DSN(dsn)
	logger.InfoContext(ctx, "database initialized: "+loggedDSN, slog.String("operation", "database_init"), slog.String("outcome", "success"), slog.String("driver", postgresDriver), slog.String("dsn", loggedDSN))
	return &Store{DB: pool}, cleanup, nil
}

func clampPoolConns(value int) int32 {
	if value > math.MaxInt32 {
		return math.MaxInt32
	}
	return int32(value)
}

func databaseConnectionError(err error, dsn string) error {
	var target *pgconn.PgError
	if errors.As(err, &target) && target.Code == "28P01" {
		return fmt.Errorf("%v; dsn: %s", err, redact.DSN(dsn))
	}
	return fmt.Errorf("ping database: %w", err)
}

func newTracer() *otelpgx.Tracer {
	return otelpgx.NewTracer(otelpgx.WithDisableAcquireTracer())
}
