class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private

  def money(cents)
    return "R$ —" if cents.nil?
    format("R$ %.2f", cents.to_i / 100.0)
  end
  helper_method :money
end
