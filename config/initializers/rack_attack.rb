# Rate limiting and request throttling with Rack::Attack.
#
# Protects against brute-force login attempts, API abuse, and DoS.
# Reference: https://github.com/rack/rack-attack
#
# Pentest finding: No rate limiting was in place, allowing unlimited
# authentication attempts and API requests.

class Rack::Attack
  ### Throttle rules ###

  # General API rate limit: 300 requests per 5 minutes per IP
  throttle('req/ip', limit: 300, period: 5.minutes) do |req|
    req.ip
  end

  # Limit login attempts: 5 per 20 seconds per IP
  throttle('logins/ip', limit: 5, period: 20.seconds) do |req|
    if req.path == '/auth/sign_in' && req.post?
      req.ip
    end
  end

  # Limit login attempts: 5 per 20 seconds per email
  throttle('logins/email', limit: 5, period: 20.seconds) do |req|
    if req.path == '/auth/sign_in' && req.post?
      # Normalize the email to prevent bypasses
      req.params['email'].to_s.downcase.strip.presence
    end
  end

  # Limit password reset requests: 5 per hour per email
  throttle('password_resets/email', limit: 5, period: 1.hour) do |req|
    if req.path == '/auth/password' && req.post?
      req.params['email'].to_s.downcase.strip.presence
    end
  end

  # Limit account registration: 3 per hour per IP
  throttle('registrations/ip', limit: 3, period: 1.hour) do |req|
    if req.path == '/auth' && req.post?
      req.ip
    end
  end

  ### Response ###

  # Return 429 Too Many Requests with Retry-After header
  self.throttled_responder = lambda do |request|
    match_data = request.env['rack.attack.match_data']
    now = match_data[:epoch_time]
    retry_after = (match_data[:period] - (now % match_data[:period])).to_i

    [
      429,
      {
        'Content-Type' => 'application/json',
        'Retry-After' => retry_after.to_s
      },
      [{ error: 'Rate limit exceeded. Retry later.', retry_after: retry_after }.to_json]
    ]
  end
end
