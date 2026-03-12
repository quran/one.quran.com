server {
  listen   3000;
  server_name  api.quran.com;

  # SECURITY: Suppress server version in headers and error pages
  server_tokens off;
  # Suppress Passenger version header
  passenger_show_version_in_header off;

  access_log  /var/log/nginx/one.quran.com/access.log;
  error_log  /var/log/nginx/one.quran.com/error.log;

  # SECURITY: Add security headers at the nginx level
  add_header X-Content-Type-Options "nosniff" always;
  add_header X-Frame-Options "DENY" always;
  add_header X-XSS-Protection "1; mode=block" always;
  add_header Referrer-Policy "strict-origin-when-cross-origin" always;
  add_header Permissions-Policy "camera=(), microphone=(), geolocation=(), payment=()" always;
  # Note: HSTS is handled by Rails force_ssl, but can also be set here for defense-in-depth
  # add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;

  location / {
    passenger_enabled on;
    passenger_user app;
    passenger_ruby /usr/bin/ruby2.2;
    passenger_app_env production;
    passenger_max_request_queue_size 200;
    root   /home/app/quran/public;
    index  index.html index.htm;
  }
}
