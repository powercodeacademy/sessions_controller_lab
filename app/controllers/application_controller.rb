class ApplicationController < ActionController::Base
  # Prevent CSRF attacks by raising an exception.
  # For APIs, you may want to use :null_session instead.
  protect_from_forgery with: :exception

  helper_method :current_username, :logged_in?

  private

  def current_username
    session[:username]
  end

  def logged_in?
    current_username.present?
  end
end