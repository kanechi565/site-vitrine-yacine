class ContactMailer < ApplicationMailer
  default from: 'noreply@yacine-photographe.com'

  def contact_email(params)
    @name = params[:name]
    @email = params[:email]
    @subject = params[:subject]
    @message = params[:message]

    mail(
      to: 'yac.nachat@gmail.com', # ← TON EMAIL ICI
      subject: "Nouveau message de contact : #{@name}"
    )
  end
end
