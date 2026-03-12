# Be sure to restart your server when you modify this file.

# Configure sensitive parameters which will be filtered from the log file.
Rails.application.config.filter_parameters += [
  :password,
  :password_confirmation,
  :current_password,
  :token,
  :access_token,
  :refresh_token,
  :secret,
  :secret_key_base,
  :facebook_app_secret,
  :uid,
  :reset_password_token,
  :confirmation_token,
  :unlock_token
]
