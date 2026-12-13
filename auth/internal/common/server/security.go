package server

import (
	"auth/internal/common/apperror"
	"auth/internal/common/authn"
	"log/slog"
	"net/http"
)

func IsHTTPSecurityError(err error) bool {
	switch apperror.Code(err) {
	case "AUTH_EMAIL_BINDING_REQUIRED", "AUTH_STEP_UP_REQUIRED", "AUTH_TOTP_ENROLLMENT_REQUIRED",
		"AUTH_VERIFICATION_INVALID", "AUTH_VERIFICATION_RATE_LIMITED", "AUTH_UNAUTHORIZED", "AUTH_VERIFICATION_UNAVAILABLE":
		return true
	default:
		return false
	}
}

func WriteHTTPSecurityError(w http.ResponseWriter, r *http.Request, err error) {
	SetVerificationErrorHeaders(w, err)
	switch apperror.Code(err) {
	case "AUTH_EMAIL_BINDING_REQUIRED", "AUTH_STEP_UP_REQUIRED", "AUTH_TOTP_ENROLLMENT_REQUIRED":
		WriteError(w, r, http.StatusForbidden, err)
	case "AUTH_VERIFICATION_INVALID":
		WriteError(w, r, http.StatusBadRequest, err)
	case "AUTH_VERIFICATION_RATE_LIMITED":
		WriteError(w, r, http.StatusTooManyRequests, err)
	case "AUTH_UNAUTHORIZED":
		WriteError(w, r, http.StatusUnauthorized, err)
	case "AUTH_VERIFICATION_UNAVAILABLE":
		WriteError(w, r, http.StatusServiceUnavailable, err)
	default:
		slog.ErrorContext(r.Context(), "http security check failed: "+err.Error(), "operation", "http_security_check", "outcome", "failure", "error", err)
		WriteError(w, r, http.StatusInternalServerError, apperror.Internal)
	}
}

func SetVerificationErrorHeaders(w http.ResponseWriter, err error) {
	switch apperror.Code(err) {
	case "AUTH_LOGIN_MFA_REQUIRED", "AUTH_STEP_UP_REQUIRED", "AUTH_VERIFICATION_INVALID", "AUTH_VERIFICATION_RATE_LIMITED", "AUTH_TOTP_ENROLLMENT_REQUIRED":
		w.Header().Set(authn.VerificationRequiredHeader, "true")
		w.Header().Set("Cache-Control", "no-store")

	}
}
