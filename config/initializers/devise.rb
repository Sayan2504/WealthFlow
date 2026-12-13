# frozen_string_literal: true

Devise.setup do |config|
  # Load the ActiveRecord ORM adapter.
  require "devise/orm/active_record"

  config.mailer_sender = "security@wealthflow.in"

  config.case_insensitive_keys = [:email]
  config.strip_whitespace_keys = [:email]
  config.skip_session_storage = [:http_auth]
  config.stretches = Rails.env.test? ? 1 : 12
  config.reconfirmable = true
  config.expire_all_remember_me_on_sign_out = true
  config.remember_for = 30.days
  config.extend_remember_period = true
  config.rememberable_options = {
    httponly: true,
    same_site: :lax,
    secure: Rails.env.production?
  }
  config.password_length = 8..128
  config.email_regexp = /\A[^@\s]+@[^@\s]+\z/
  config.reset_password_within = 6.hours
  config.paranoid = true
  config.sign_out_via = :delete

  # Hotwire / Turbo HTTP response semantics
  config.responder.error_status = :unprocessable_content
  config.responder.redirect_status = :see_other
end

