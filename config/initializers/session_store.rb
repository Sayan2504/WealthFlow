# frozen_string_literal: true

Rails.application.config.session_store :cookie_store,
  key: "_wealthflow_session",
  expire_after: 30.days,
  same_site: :lax,
  httponly: true,
  secure: Rails.env.production?
