require "test_helper"

class CurrentTest < ActiveSupport::TestCase
  test "Current.user delegates to session.user" do
    user = users(:owner)
    session = user.sessions.create!(user_agent: "Test", ip_address: "127.0.0.1")

    Current.session = session
    assert_equal user, Current.user
  end

  test "Current.user returns nil when session is nil" do
    Current.session = nil
    assert_nil Current.user
  end

  test "Current.account delegates to user.account" do
    user = users(:owner)
    account = accounts(:basic)
    session = user.sessions.create!(user_agent: "Test", ip_address: "127.0.0.1")

    Current.session = session
    assert_equal account, Current.account
  end

  test "Current.account returns nil when user is nil" do
    Current.session = nil
    assert_nil Current.account
  end
end
