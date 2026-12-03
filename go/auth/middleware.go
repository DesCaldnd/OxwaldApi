package auth

import (
	"context"
	"encoding/json"
	"errors"
	"net/http"
	"strings"

	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
)

type middlewareConfig struct {
	requiredTier   AppTier
	requiredScopes []string
	allowAnonymous bool
	skipMethods    map[string]struct{}
}

// Option configures gRPC interceptors and HTTP middleware.
type Option func(*middlewareConfig)

// RequireTier restricts access to tokens carrying the specified AppTier
// (e.g. RequireTier(TierEcosystem)).
func RequireTier(tier AppTier) Option {
	return func(cfg *middlewareConfig) {
		cfg.requiredTier = tier
	}
}

// RequireScope requires the authenticated principal to have the specified OAuth scope.
// May be passed multiple times to require multiple scopes.
func RequireScope(scope string) Option {
	return func(cfg *middlewareConfig) {
		if scope != "" {
			cfg.requiredScopes = append(cfg.requiredScopes, scope)
		}
	}
}

// AllowAnonymous allows requests without a bearer token to proceed without an AuthPrincipal
// in context. If a bearer token is present, it is still verified and rejected if invalid.
func AllowAnonymous() Option {
	return func(cfg *middlewareConfig) {
		cfg.allowAnonymous = true
	}
}

// SkipMethods bypasses authentication and authorization for the given gRPC full method
// names (e.g. "/grpc.health.v1.Health/Check") or HTTP request paths (e.g. "/healthz").
func SkipMethods(methods ...string) Option {
	return func(cfg *middlewareConfig) {
		if cfg.skipMethods == nil {
			cfg.skipMethods = make(map[string]struct{}, len(methods))
		}
		for _, m := range methods {
			cfg.skipMethods[m] = struct{}{}
		}
	}
}

func buildMiddlewareConfig(opts []Option) *middlewareConfig {
	cfg := &middlewareConfig{}
	for _, opt := range opts {
		if opt != nil {
			opt(cfg)
		}
	}
	return cfg
}

func (cfg *middlewareConfig) shouldSkip(methodOrPath string) bool {
	if len(cfg.skipMethods) == 0 {
		return false
	}
	_, ok := cfg.skipMethods[methodOrPath]
	return ok
}

func (cfg *middlewareConfig) authorize(p *AuthPrincipal) error {
	if cfg.requiredTier != "" && p.AppTier != cfg.requiredTier {
		return ErrInsufficientTier
	}
	for _, scope := range cfg.requiredScopes {
		if !p.HasScope(scope) {
			return ErrInsufficientScope
		}
	}
	return nil
}

func extractBearerToken(headerValue string) (string, bool) {
	if headerValue == "" {
		return "", false
	}
	parts := strings.SplitN(strings.TrimSpace(headerValue), " ", 2)
	if len(parts) != 2 || !strings.EqualFold(parts[0], "Bearer") {
		return "", false
	}
	token := strings.TrimSpace(parts[1])
	if token == "" {
		return "", false
	}
	return token, true
}

func extractGRPCBearer(ctx context.Context) (string, bool) {
	md, ok := metadata.FromIncomingContext(ctx)
	if !ok {
		return "", false
	}
	vals := md.Get("authorization")
	if len(vals) == 0 {
		return "", false
	}
	return extractBearerToken(vals[0])
}

func toGRPCError(err error) error {
	if errors.Is(err, ErrInsufficientTier) || errors.Is(err, ErrInsufficientScope) {
		return status.Error(codes.PermissionDenied, err.Error())
	}
	return status.Error(codes.Unauthenticated, err.Error())
}

// UnaryServerInterceptor returns a gRPC UnaryServerInterceptor that verifies bearer JWTs,
// enforces configured tier/scope rules, and stores the AuthPrincipal in the handler context.
func UnaryServerInterceptor(v *Verifier, opts ...Option) grpc.UnaryServerInterceptor {
	cfg := buildMiddlewareConfig(opts)

	return func(ctx context.Context, req any, info *grpc.UnaryServerInfo, handler grpc.UnaryHandler) (any, error) {
		if info != nil && cfg.shouldSkip(info.FullMethod) {
			return handler(ctx, req)
		}

		token, ok := extractGRPCBearer(ctx)
		if !ok {
			if cfg.allowAnonymous {
				return handler(ctx, req)
			}
			return nil, toGRPCError(ErrMissingToken)
		}

		principal, err := v.Verify(ctx, token)
		if err != nil {
			return nil, toGRPCError(err)
		}
		if err := cfg.authorize(principal); err != nil {
			return nil, toGRPCError(err)
		}

		return handler(WithPrincipal(ctx, principal), req)
	}
}

type wrappedServerStream struct {
	grpc.ServerStream
	ctx context.Context
}

func (w *wrappedServerStream) Context() context.Context {
	return w.ctx
}

// StreamServerInterceptor returns a gRPC StreamServerInterceptor that verifies bearer JWTs,
// enforces configured tier/scope rules, and wraps ServerStream with the enriched context.
func StreamServerInterceptor(v *Verifier, opts ...Option) grpc.StreamServerInterceptor {
	cfg := buildMiddlewareConfig(opts)

	return func(srv any, ss grpc.ServerStream, info *grpc.StreamServerInfo, handler grpc.StreamHandler) error {
		if info != nil && cfg.shouldSkip(info.FullMethod) {
			return handler(srv, ss)
		}

		ctx := ss.Context()
		token, ok := extractGRPCBearer(ctx)
		if !ok {
			if cfg.allowAnonymous {
				return handler(srv, ss)
			}
			return toGRPCError(ErrMissingToken)
		}

		principal, err := v.Verify(ctx, token)
		if err != nil {
			return toGRPCError(err)
		}
		if err := cfg.authorize(principal); err != nil {
			return toGRPCError(err)
		}

		wrapped := &wrappedServerStream{
			ServerStream: ss,
			ctx:          WithPrincipal(ctx, principal),
		}
		return handler(srv, wrapped)
	}
}

type httpErrorResponse struct {
	Code  string `json:"code"`
	Error string `json:"error"`
}

func writeHTTPAuthError(w http.ResponseWriter, err error) {
	statusCode := http.StatusUnauthorized
	code := "unauthenticated"
	if errors.Is(err, ErrInsufficientTier) || errors.Is(err, ErrInsufficientScope) {
		statusCode = http.StatusForbidden
		code = "permission_denied"
	}

	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(statusCode)
	_ = json.NewEncoder(w).Encode(httpErrorResponse{
		Code:  code,
		Error: err.Error(),
	})
}

// HTTPMiddleware returns a net/http middleware that verifies bearer JWTs, enforces
// configured tier/scope rules, and attaches the AuthPrincipal to the request context.
// Authentication failures return HTTP 401 JSON; authorization failures return HTTP 403 JSON.
func HTTPMiddleware(v *Verifier, opts ...Option) func(http.Handler) http.Handler {
	cfg := buildMiddlewareConfig(opts)

	return func(next http.Handler) http.Handler {
		return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
			if cfg.shouldSkip(r.URL.Path) {
				next.ServeHTTP(w, r)
				return
			}

			token, ok := extractBearerToken(r.Header.Get("Authorization"))
			if !ok {
				if cfg.allowAnonymous {
					next.ServeHTTP(w, r)
					return
				}
				writeHTTPAuthError(w, ErrMissingToken)
				return
			}

			principal, err := v.Verify(r.Context(), token)
			if err != nil {
				writeHTTPAuthError(w, err)
				return
			}
			if err := cfg.authorize(principal); err != nil {
				writeHTTPAuthError(w, err)
				return
			}

			next.ServeHTTP(w, r.WithContext(WithPrincipal(r.Context(), principal)))
		})
	}
}
