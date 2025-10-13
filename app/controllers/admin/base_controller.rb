class Admin::BaseController < ApplicationController
  include AdminAuthentication

  before_action :require_admin

  # Don't require user authentication for admin area
  skip_before_action :require_authentication, raise: false

  layout "admin"

  inertia_share do
    if admin_authenticated?
      {
        current_admin: current_admin.as_json(only: [:id, :email, :name]),
        impersonating_user: Current.user&.as_json(only: [:id, :email, :name])
      }
    else
      {}
    end
  end
end
