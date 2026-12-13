package metadata

import (
	"errors"
	"log/slog"
	"net/http"

	"auth/internal/common/apperror"
	"auth/internal/common/auditctx"
	"auth/internal/common/authn"
	"auth/internal/common/server"
	"auth/internal/modules"
	"github.com/go-chi/chi/v5"
)

var _ modules.HTTPModule = (*Module)(nil)
var _ modules.HTTPLocalizer = (*Module)(nil)

func (*Module) Name() string { return "/metadata" }

func (m *Module) HTTP() http.Handler {
	r := chi.NewRouter()
	server.RecordHTTP(r, m)
	r.Get("/", m.get)
	r.Patch("/", m.publish)
	return r
}

func (m *Module) get(w http.ResponseWriter, r *http.Request) {
	value, err := m.Get(r.Context())
	if errors.Is(err, ErrNotFound) {
		server.WriteError(w, r, http.StatusNotFound, ErrNotFound)
		return
	}
	if err != nil {
		slog.ErrorContext(r.Context(), "get metadata failed: "+err.Error(), "operation", "get_metadata", "outcome", "failure", "error", err)
		server.WriteError(w, r, http.StatusInternalServerError, apperror.Internal)
		return
	}
	server.WriteOK(w, value)
}

func (m *Module) publish(w http.ResponseWriter, r *http.Request) {
	var input PublishInput
	if err := server.DecodeJSON(w, r, &input, server.BodyDictionary); err != nil {
		server.WriteError(w, r, http.StatusBadRequest, err)
		return
	}
	value, err := m.Publish(r.Context(), input)
	switch {
	case err == nil:
		auditctx.ResourceOperation(r.Context(), "update", "1")
		server.WriteOK(w, value)
	case errors.Is(err, authn.ErrPermissionAdministrationRequired), errors.Is(err, authn.ErrPermissionGrantRequired):
		server.WriteError(w, r, http.StatusForbidden, err)
	case errors.Is(err, ErrVersionConflict):
		server.WriteError(w, r, http.StatusConflict, err)
	case errors.Is(err, ErrInvalid), errors.Is(err, ErrGroupNotEmpty):
		server.WriteError(w, r, http.StatusBadRequest, err)
	case errors.Is(err, ErrNotFound):
		server.WriteError(w, r, http.StatusNotFound, ErrNotFound)
	default:
		slog.ErrorContext(r.Context(), "publish metadata failed: "+err.Error(), "operation", "publish_metadata", "outcome", "failure", "error", err)
		server.WriteError(w, r, http.StatusInternalServerError, apperror.Internal)
	}
}
