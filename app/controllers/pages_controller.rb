class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :home, :portfolio, :about, :services, :contact, :create]

  def home
    @sport_photos = Photo.gallery_sport.limit(4).with_attached_image
    @paysage_photos = Photo.gallery_paysage.limit(4).with_attached_image
  end

  def portfolio
    @photos = Photo.portfolio
  end

  def about
  end

  def services
  end

  def contact
  end

  def create
    ContactMailer.contact_email({
      name:    params[:name],
      email:   params[:email],
      subject: params[:subject],
      message: params[:message]
    }).deliver_now

    redirect_to contact_path, notice: "Votre message a bien été envoyé !"
  end

  private

  def contact_params
    params.permit(:name, :email, :subject, :message)
  end
end
