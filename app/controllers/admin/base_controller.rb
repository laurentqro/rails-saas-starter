class Admin::BaseController < ApplicationController
  include AdminAuthentication

  before_action :require_admin

  # Don't require user authentication for admin area
  skip_before_action :require_authentication, raise: false

  # Note: layout "admin" will be added when AdminLayout is created in Task 5
end
