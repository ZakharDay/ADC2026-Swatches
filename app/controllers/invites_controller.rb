class InvitesController < ApplicationController
  load_and_authorize_resource

  def index
    @invites = Invite.used
  end

  def update
    @invite = Invite.find(params.expect(:id))
    token = SecureRandom.hex(128)

    respond_to do |format|
      if @invite.update({ email: params[:invite][:email], token: token })
        InviteMailer.with(email: params[:invite][:email], token: token).send_link.deliver_now
        format.html { redirect_to profile_path, notice: "Invite was successfully updated.", status: :see_other }
      else
        format.html { redirect_to profile_path, status: :unprocessable_content }
      end
    end
  end

  def use
  end

  def create_user
    invite = Invite.find_by_token(params.expect(:token))

    if invite
      user = User.create(email: invite.email, password: params.expect(:password))
      invite.update({ token: "", invitee_id: user.id })

      redirect_to new_user_session_path, notice: "User created"
    end
  end

end
