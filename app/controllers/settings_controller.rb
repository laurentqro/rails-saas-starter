class SettingsController < ApplicationController
  def profile
    render inertia: "settings/Profile", props: {
      user: current_user.as_json(only: [:id, :email, :name, :avatar_url, :role])
    }
  end

  def account
    render inertia: "settings/Account", props: {
      account: current_account.as_json(only: [:id, :name, :subdomain, :plan_type]),
      is_admin: current_user.admin?
    }
  end

  def team
    render inertia: "settings/Team"
  end

  def billing
    render inertia: "settings/Billing"
  end

  def notifications
    render inertia: "settings/Notifications"
  end
end
