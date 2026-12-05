//go:build !docsrecord

package server

import (
	"net/http"

	"auth/internal/modules"
	"github.com/go-chi/chi/v5"
)

// RecordHTTP is a no-op outside docsrecord builds.
func RecordHTTP(chi.Router, modules.HTTPModule) {}

// RecordModuleCatalog is a no-op outside docsrecord builds.
func RecordModuleCatalog(...modules.HTTPModule) {}

func wrapRecordedMount(_ string, _ modules.HTTPModule, next http.Handler) http.Handler { return next }

func wrapRecordedHealth(next http.Handler) http.Handler { return next }

func recordDecodedType(http.ResponseWriter, *http.Request, any) {}

func recordWrittenType(http.ResponseWriter, int, any) {}
