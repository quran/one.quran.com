# Security headers middleware for the application.
# These headers protect against common web vulnerabilities.
#
# Reference: OWASP Secure Headers Project
# https://owasp.org/www-project-secure-headers/

Rails.application.config.action_dispatch.default_headers.merge!(
  # Prevent MIME type sniffing
  'X-Content-Type-Options' => 'nosniff',

  # Prevent clickjacking - deny all framing
  'X-Frame-Options' => 'DENY',

  # Enable XSS filter in older browsers
  'X-XSS-Protection' => '1; mode=block',

  # Control referrer information sent with requests
  'Referrer-Policy' => 'strict-origin-when-cross-origin',

  # Restrict browser features / permissions
  'Permissions-Policy' => 'camera=(), microphone=(), geolocation=(), payment=()',

  # Content Security Policy
  # NOTE: Adjust script-src and style-src if the app serves frontend assets.
  # This is an API-only app, so a restrictive policy is appropriate.
  'Content-Security-Policy' => "default-src 'none'; frame-ancestors 'none'; base-uri 'self'; form-action 'self'"
)
