class ApplicationController < ActionController::Base  
  
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Disable CSRF verification for API endpoints (Postman / external API clients)
  protect_from_forgery with: :null_session
end