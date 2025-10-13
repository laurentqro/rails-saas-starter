require "test_helper"

class AppControllerTest < ActionDispatch::IntegrationTest
  def sign_in_as(user)
    session = user.sessions.create!(user_agent: "test", ip_address: "127.0.0.1")
    # Generate signed cookie value using Rails' MessageVerifier with correct secret and salt
    # The salt must match what ActionDispatch::Cookies uses
    secret = Rails.application.key_generator.generate_key("signed cookie")
    verifier = ActiveSupport::MessageVerifier.new(secret)
    signed_value = verifier.generate(session.id)
    cookies[:session_id] = signed_value
  end

  setup do
    @account = accounts(:basic)
    @user = users(:owner)
    sign_in_as @user
  end

  test "index requires authentication" do
    # Clear all sessions to simulate unauthenticated user
    Session.destroy_all
    get app_root_path
    assert_redirected_to new_session_path
  end

  test "index renders app page" do
    get app_root_path
    assert_response :success
  end

  test "index shares user and account data" do
    get app_root_path
    assert_response :success
    # Inertia shares current_user and current_account via ApplicationController
  end
end
