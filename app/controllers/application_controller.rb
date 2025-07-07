class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  # Stub for current_user - will be replaced by Devise later
  helper_method :current_user
  
  private
  
  def current_user
    @current_user ||= User.first_or_create!(
      email: "test@example.com",
      name: "Test User"
    )
  end
end
