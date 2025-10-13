class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new ]

  def new
    render inertia: "auth/SignIn"
  end

  def destroy
    terminate_session
    redirect_to new_session_path, notice: "Signed out successfully"
  end
end
