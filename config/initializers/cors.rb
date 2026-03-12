# CORS (Cross-Origin Resource Sharing) configuration.
#
# SECURITY: Do NOT use '*' as the origin. Only allow known, trusted frontends.
# Update the origins list below to match your actual frontend domain(s).
#
# Pentest finding: The API previously returned Access-Control-Allow-Origin: *
# which allowed any website to make authenticated requests to the API.

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # TODO: Replace these with your actual production frontend domains.
    # Example: origins 'https://quran.com', 'https://www.quran.com'
    origins ENV.fetch('CORS_ALLOWED_ORIGINS', 'https://quran.com').split(',')

    resource '*',
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head],
      credentials: true,
      max_age: 86400
  end
end
