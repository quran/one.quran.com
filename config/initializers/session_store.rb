# Be sure to restart your server when you modify this file.

Rails.application.config.session_store :cookie_store,
  key: '_one_quran_session',
  secure: Rails.env.production?,
  httponly: true,
  same_site: :lax
