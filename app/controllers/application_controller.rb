class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  helper_method :current_user_id

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  include Clerk::Authenticatable

  private

  def require_clerk_session!
    return if clerk&.session

    redirect_to (clerk&.sign_in_url || "/sign-in")
  end

  def current_user_id
    clerk.session&.fetch("sub", nil)
  end
end
