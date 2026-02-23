# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

puts "🧹 Nettoyage des anciennes photos..."
Photo.destroy_all

puts "📸 Création des photos..."

photos_data = [
  # PHOTOS DU SLIDER
  {
    title: "vague mer",
    alt: "Petit sapin eneiger",
    category: "slider",  # ← CATÉGORIE
    position: 1,
    filename: "slider/IMG_9136.jpg"
  },
  {
    title: "Mariage",
    alt: "Plantes sauvages enneigees",
    category: "slider",
    position: 2,
    filename: "slider/IMG_9108.jpg"
  },
  {
    title: "Famille",
    alt: "Mer agitée ",
    category: "slider",
    position: 3,
    filename: "slider/DSC00366.jpg"
  },
  {
    title: "Corporate",
    alt: "Arbre solitaire",
    category: "slider",
    position: 4,
    filename: "slider/PETIT_ARBRE.jpg"
  },

  # PHOTO DE PROFIL
  {
    title: "Yacine - Photographe professionnel",
    alt: "Portrait de Yacine",
    category: "profile", # ← CATÉGORIE DIFFÉRENTE
    position: 1,
    filename: "profil/profil.jpg" # ← FICHIER DE PROFIL
  },

  # PHOTOS SPORT (4 photos)
  {
    title: "Action sportive 1",
    alt: "Duel au saut",
    category: "gallery_sport",
    position: 1,
    filename: "photo_sport/saut.jpg"
  },
  {
    title: "Action sportive 2",
    alt: "concentration au lancer franc ",
    category: "gallery_sport",
    position: 2,
    filename: "photo_sport/lancer_franc.jpg"
  },
  {
    title: "Action sportive 3",
    alt: "check entre coequipiers",
    category: "gallery_sport",
    position: 3,
    filename: "photo_sport/check.jpg"
  },
  {
    title: "Action sportive 4",
    alt: "Femme en action de basketball",
    category: "gallery_sport",
    position: 4,
    filename: "photo_sport/basket_femme.jpg"
  },

  # PHOTOS PAYSAGE (4 photos)
  {
    title: "Paysage nature 1",
    alt: "Photographie d'un lac entouré d'herbe",
    category: "gallery_paysage",
    position: 1,
    filename: "photo_paysage/lac_herbe.jpg"
  },
  {
    title: "Paysage nature 2",
    alt: "Photographie d'une vague",
    category: "gallery_paysage",
    position: 2,
    filename: "photo_paysage/vague.jpg"
  },
  {
    title: "Paysage nature 3",
    alt: "Photographie de trois oiseaux se reposant",
    category: "gallery_paysage",
    position: 3,
    filename: "photo_paysage/vautour.jpg"
  },
  {
    title: "Paysage nature 4",
    alt: "Photographie d'un homme face à une grande vague",
    category: "gallery_paysage",
    position: 4,
    filename: "photo_paysage/homme_vague.jpg"
  },

   # ========== PORTFOLIO SPORT (18 photos) ==========
  {
    title: "Action Basketball 1",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 5,
    filename: "portefolio_sport/IMG_8198.jpg"
  },
  {
    title: "Action Basketball 2",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 6,
    filename: "portefolio_sport/IMG_8256 (1).jpg"
  },
  {
    title: "Action Basketball 3",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 7,
    filename: "portefolio_sport/IMG_8281 (1).jpg"
  },
  {
    title: "Action Basketball 4",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 8,
    filename: "portefolio_sport/IMG_8296 (1).jpg"
  },
  {
    title: "Action Basketball 5",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 9,
    filename: "portefolio_sport/IMG_8303 (1).jpg"
  },
  {
    title: "Action Basketball 6",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 10,
    filename: "portefolio_sport/IMG_8319 (1).jpg"
  },
  {
    title: "Action Basketball 7",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 11,
    filename: "portefolio_sport/IMG_8348 (1).jpg"
  },
  {
    title: "Action Basketball 8",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 12,
    filename: "portefolio_sport/IMG_8393.jpg"
  },
  {
    title: "Action Basketball 9",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 13,
    filename: "portefolio_sport/IMG_8425.jpg"
  },
  {
    title: "Action Basketball 10",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 14,
    filename: "portefolio_sport/IMG_8487.jpg"
  },
  {
    title: "Action Basketball 11",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 15,
    filename: "portefolio_sport/IMG_8583.jpg"
  },
  {
    title: "Action Basketball 12",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 16,
    filename: "portefolio_sport/IMG_8585.jpg"
  },
  {
    title: "Action Basketball 13",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 17,
    filename: "portefolio_sport/IMG_8607.jpg"
  },
  {
    title: "Action Basketball 14",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 18,
    filename: "portefolio_sport/IMG_8625.jpg"
  },
  {
    title: "Action Basketball 15",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 19,
    filename: "portefolio_sport/IMG_8689.jpg"
  },
  {
    title: "Action Basketball 16",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 20,
    filename: "portefolio_sport/IMG_9000.jpg"
  },
  {
    title: "Action Basketball 17",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 21,
    filename: "portefolio_sport/IMG_9086.jpg"
  },
  {
    title: "Action Basketball 18",
    alt: "Photographie sport basketball",
    category: "gallery_sport",
    position: 22,
    filename: "portefolio_sport/IMG_9093.jpg"
  },

  # ========== PORTFOLIO PAYSAGE (47 photos) ==========
  {
    title: "Paysage 1",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 5,
    filename: "portefolio_paysage/20231101175821_IMG_5502(1).jpg"
  },
  {
    title: "Paysage 2",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 6,
    filename: "portefolio_paysage/20231105164704_IMG_5721 (1).jpg"
  },
  {
    title: "Paysage 3",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 7,
    filename: "portefolio_paysage/20240422193759_IMG_6072.jpg"
  },
  {
    title: "Paysage 4",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 8,
    filename: "portefolio_paysage/20240423113348_IMG_6096.jpg"
  },
  {
    title: "Paysage 5",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 9,
    filename: "portefolio_paysage/20240423141506_IMG_6147.jpg"
  },
  {
    title: "Paysage 6",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 10,
    filename: "portefolio_paysage/20240528170818_IMG_6353.jpg"
  },
  {
    title: "Paysage 7",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 11,
    filename: "portefolio_paysage/20240528171417_IMG_6375.jpg"
  },
  {
    title: "Paysage 8",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 12,
    filename: "portefolio_paysage/20240622143618_IMG_6685.jpg"
  },
  {
    title: "Paysage 9",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 13,
    filename: "portefolio_paysage/20241212175625_IMG_7269.jpg"
  },
  {
    title: "Paysage 10",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 14,
    filename: "portefolio_paysage/dji_fly_20231126_104734_538_1705437616367_photo.jpg"
  },
  {
    title: "Paysage 11",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 15,
    filename: "portefolio_paysage/dji_fly_20240206_153538_869_1707344813169_photo.jpg"
  },
  {
    title: "Paysage 12",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 16,
    filename: "portefolio_paysage/dji_fly_20240617_211508_997_1719173233147_photo (1).jpg"
  },
  {
    title: "Paysage 13",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 17,
    filename: "portefolio_paysage/dji_fly_20240617_211508_997_1719173233147_photo (3).jpg"
  },
  {
    title: "Paysage 14",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 18,
    filename: "portefolio_paysage/dji_fly_20241212_171132_109_1734029818139_photo.jpg"
  },
  {
    title: "Paysage 15",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 19,
    filename: "portefolio_paysage/dji_fly_20250709_115104_902_1752083619584_photo.jpg"
  },
  {
    title: "Paysage 16",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 20,
    filename: "portefolio_paysage/DSC00121.jpg"
  },
  {
    title: "Paysage 17",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 21,
    filename: "portefolio_paysage/DSC00139.jpg"
  },
  {
    title: "Paysage 18",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 22,
    filename: "portefolio_paysage/DSC00356.jpg"
  },
  {
    title: "Paysage 19",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 23,
    filename: "portefolio_paysage/DSC00485.jpg"
  },
  {
    title: "Paysage 20",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 24,
    filename: "portefolio_paysage/DSC00503.jpg"
  },
  {
    title: "Paysage 21",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 25,
    filename: "portefolio_paysage/DSC00526.jpg"
  },
  {
    title: "Paysage 22",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 26,
    filename: "portefolio_paysage/DSC00526-Enhanced-NR.jpg"
  },
  {
    title: "Paysage 23",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 27,
    filename: "portefolio_paysage/DSC00529.jpg"
  },
  {
    title: "Paysage 24",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 28,
    filename: "portefolio_paysage/DSC00530.jpg"
  },
  {
    title: "Paysage 25",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 29,
    filename: "portefolio_paysage/DSC01393 (1).jpg"
  },
  {
    title: "Paysage 26",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 30,
    filename: "portefolio_paysage/DSC01393.jpg"
  },
  {
    title: "Paysage 27",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 31,
    filename: "portefolio_paysage/DSC06381.jpg"
  },
  {
    title: "Paysage 28",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 32,
    filename: "portefolio_paysage/DSC06530.jpg"
  },
  {
    title: "Paysage 29",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 33,
    filename: "portefolio_paysage/IMG_5814-Enhanced-NR.jpg"
  },
  {
    title: "Paysage 30",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 34,
    filename: "portefolio_paysage/IMG_5831-Enhanced-NR (1).jpg"
  },
  {
    title: "Paysage 31",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 35,
    filename: "portefolio_paysage/IMG_5995.jpg"
  },
  {
    title: "Paysage 32",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 36,
    filename: "portefolio_paysage/IMG_5995-Enhanced-NR.jpg"
  },
  {
    title: "Paysage 33",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 37,
    filename: "portefolio_paysage/IMG_6001.jpg"
  },
  {
    title: "Paysage 34",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 38,
    filename: "portefolio_paysage/IMG_7076 (1).jpg"
  },
  {
    title: "Paysage 35",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 39,
    filename: "portefolio_paysage/IMG_7097.jpg"
  },
  {
    title: "Paysage 36",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 40,
    filename: "portefolio_paysage/IMG_7110.jpg"
  },
  {
    title: "Paysage 37",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 41,
    filename: "portefolio_paysage/IMG_7124.jpg"
  },
  {
    title: "Paysage 38",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 42,
    filename: "portefolio_paysage/IMG_7125.jpg"
  },
  {
    title: "Paysage 39",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 43,
    filename: "portefolio_paysage/IMG_7202.jpg"
  },
  {
    title: "Paysage 40",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 44,
    filename: "portefolio_paysage/IMG_7473.jpg"
  },
  {
    title: "Paysage 41",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 45,
    filename: "portefolio_paysage/IMG_7503.jpg"
  },
  {
    title: "Paysage 42",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 46,
    filename: "portefolio_paysage/IMG_8035.jpg"
  },
  {
    title: "Paysage 43",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 47,
    filename: "portefolio_paysage/IMG_8699 (1).jpg"
  },
  {
    title: "Paysage 44",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 48,
    filename: "portefolio_paysage/IMG_9108 (1).jpg"
  },
  {
    title: "Paysage 45",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 49,
    filename: "portefolio_paysage/IMG_9136 (1).jpg"
  },
  {
    title: "Paysage 46",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 50,
    filename: "portefolio_paysage/IMG_9148 (1).jpg"
  },
  {
    title: "Paysage 47",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 51,
    filename: "portefolio_paysage/IMG_9153 (1).jpg"
  },
  {
    title: "Paysage 48",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 52,
    filename: "photo_italie/DSC08174.jpg"
  },
  {
    title: "Paysage 49",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 53,
    filename: "photo_italie/DSC08176.jpg"
  },
  {
    title: "Paysage 50",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 54,
    filename: "photo_italie/DSC08177.jpg"
  },
  {
    title: "Paysage 51",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 55,
    filename: "photo_italie/DSC08184.jpg"
  },
  {
    title: "Paysage 52",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 56,
    filename: "photo_italie/DSC08188.jpg"
  },
  {
    title: "Paysage 53",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 57,
    filename: "photo_italie/DSC08192.jpg"
  },
  {
    title: "Paysage 54",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 58,
    filename: "photo_italie/DSC08197.jpg"
  },
  {
    title: "Paysage 55",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 59,
    filename: "photo_italie/IMG_8052.jpg"
  },
  {
    title: "Paysage 56",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 60,
    filename: "photo_italie/IMG_8053.jpg"
  },
  {
    title: "Paysage 57",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 61,
    filename: "photo_italie/IMG_8055.jpg"
  },
  {
    title: "Paysage 58",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 62,
    filename: "photo_italie/IMG_8057.jpg"
  },
  {
    title: "Paysage 59",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 63,
    filename: "photo_italie/IMG_8058.jpg"
  },
  {
    title: "Paysage 60",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 64,
    filename: "photo_italie/IMG_8069.jpg"
  },
  {
    title: "Paysage 61",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 65,
    filename: "photo_italie/IMG_8074.jpg"
  },
  {
    title: "Paysage 62",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 66,
    filename: "photo_italie/IMG_8075.jpg"
  },
  {
    title: "Paysage 63",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 67,
    filename: "photo_italie/IMG_8079.jpg"
  },
  {
    title: "Paysage 64",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 68,
    filename: "photo_italie/IMG_8080.jpg"
  },
  {
    title: "Paysage 65",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 69,
    filename: "photo_italie/IMG_8085.jpg"
  },
  {
    title: "Paysage 66",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 70,
    filename: "photo_italie/IMG_8091.jpg"
  },
  {
    title: "Paysage 67",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 71,
    filename: "photo_italie/IMG_8095.jpg"
  },
  {
    title: "Paysage 68",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 72,
    filename: "photo_italie/IMG_8097.jpg"
  },
  {
    title: "Paysage 69",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 73,
    filename: "photo_italie/IMG_8100.jpg"
  },
  {
    title: "Paysage 70",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 74,
    filename: "photo_italie/IMG_8103.jpg"
  },
  {
    title: "Paysage 71",
    alt: "Photographie paysage nature",
    category: "gallery_paysage",
    position: 75,
    filename: "photo_italie/IMG_8110.jpg"
  },
  # PHOTO ACTION POUR PAGE ABOUT
  {
    title: "Photo action page About",
    alt: "Action sportive dynamique",
    category: "about_action",
    position: 1,
    filename: "portefolio_sport/IMG_8393.jpg" # Choisis le fichier que tu veux
  }
]

# Création des photos
photos_data.each do |data|
  photo = Photo.create!(
    title: data[:title],
    alt_text: data[:alt],
    category: data[:category],
    position: data[:position]
  )

  file_path = Rails.root.join('app/assets/images', data[:filename])
  if File.exist?(file_path)
    photo.image.attach(io: File.open(file_path), filename: File.basename(data[:filename]))
    puts "✅ #{data[:category]} - #{photo.title}"
  else
    puts "❌ Fichier non trouvé : #{data[:filename]}"
  end
end

puts "\n🎉 #{Photo.count} photos créées !"
puts "   - Slider : #{Photo.slider.count}"
puts "   - Profil : #{Photo.profile.count}"
puts "   - Sport : #{Photo.gallery_sport.count}"
puts "   - Paysage : #{Photo.gallery_paysage.count}"
