class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :require_basic_auth

  private

  def require_basic_auth
    authenticate_or_request_with_http_basic("kamal-ui") do |username, password|
      secure_compare(username, basic_auth_username) && secure_compare(password, basic_auth_password)
    end
  end

  def basic_auth_username
    ENV.fetch("KAMAL_UI_USERNAME", "kamal")
  end

  def basic_auth_password
    if Rails.env.production? && ENV["KAMAL_UI_PASSWORD"].blank?
      raise "KAMAL_UI_PASSWORD must be set in production"
    end

    ENV.fetch("KAMAL_UI_PASSWORD", "kamal-ui")
  end

  def secure_compare(value, expected)
    ActiveSupport::SecurityUtils.secure_compare(value.to_s, expected.to_s)
  rescue ArgumentError
    false
  end
end
