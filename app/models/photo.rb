class Photo < ApplicationRecord
  has_one_attached :image

  validates :title, presence: true
  validates :position, presence: true
  validates :category, presence: true

  # Scopes pour filtrer par catégorie
  scope :ordered, -> { order(position: :asc) }
  scope :slider, -> { where(category: 'slider').ordered }
  scope :profile, -> { where(category: 'profile').ordered }
  scope :gallery, -> { where(category: ['gallery_sport', 'gallery_paysage']).ordered }
  scope :gallery_sport, -> { where(category: 'gallery_sport').ordered }
  scope :gallery_paysage, -> { where(category: 'gallery_paysage').ordered }
  scope :portfolio, -> { where(category: ['gallery_sport', 'gallery_paysage', 'gallery_video']).ordered }
  scope :about_action, -> { where(category: 'about_action').ordered }
end
