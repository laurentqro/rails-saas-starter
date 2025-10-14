class SettingsController < ApplicationController
  def profile
    render inertia: "settings/Profile", props: {
      user: current_user.as_json(only: [:id, :email, :name, :avatar_url, :role])
    }
  end

  def account
    render inertia: "settings/Account", props: {
      user: current_user.as_json(only: [:id, :email, :name, :avatar_url, :role]),
      account: current_account.as_json(only: [:id, :name, :subdomain, :plan_type])
    }
  end

  def team
    members = current_account.users.order(created_at: :asc)
    render inertia: "settings/Team", props: {
      user: current_user.as_json(only: [:id, :email, :name, :avatar_url, :role]),
      team_members: members.as_json(only: [:id, :email, :name, :role, :created_at])
    }
  end

  def billing
    subscription = current_account.active_subscription
    render inertia: "settings/Billing", props: {
      user: current_user.as_json(only: [:id, :email, :name, :avatar_url, :role]),
      subscription: subscription&.as_json(only: [:id, :status, :plan_type, :current_period_end])
    }
  end
end
