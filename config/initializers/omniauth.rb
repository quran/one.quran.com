# OmniAuth configuration for Facebook login.
#
# SECURITY: Only request the minimum permissions needed.
# Removed user_location (excessive scope not required for authentication).
Rails.application.config.middleware.use OmniAuth::Builder do
  provider :facebook, ENV.fetch('FACEBOOK_APP_ID'), ENV.fetch('FACEBOOK_APP_SECRET'),
    scope: 'email,public_profile',
    info_fields: 'name,first_name,last_name,link,email'
end
