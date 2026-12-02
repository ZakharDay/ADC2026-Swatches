class InviteMailer < ApplicationMailer

  def send_link
    @url = use_invite_url(params[:token])
    mail(to: params[:email], subject: "You've been invited to ADC Swatches")
  end

end
