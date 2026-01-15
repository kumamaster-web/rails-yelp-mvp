# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all

puts "Creating restaurants..."

Restaurant.create!(
  name: "La Tour d'Argent",
  address: "15 Quai de la Tournelle, 75005 Paris",
  phone_number: "01 43 54 23 31",
  category: "french"
)

Restaurant.create!(
  name: "Sushi Dai",
  address: "5-2-1 Tsukiji, Chuo City, Tokyo",
  phone_number: "+81 3-3547-6797",
  category: "japanese"
)

Restaurant.create!(
  name: "Osteria Francescana",
  address: "Via Stella, 22, 41121 Modena, Italy",
  phone_number: "+39 059 223912",
  category: "italian"
)

Restaurant.create!(
  name: "Beijing Duck House",
  address: "123 Chinatown Street, London",
  phone_number: "+44 20 7437 1539",
  category: "chinese"
)

Restaurant.create!(
  name: "Comme Chez Soi",
  address: "Place Rouppe 23, 1000 Brussels, Belgium",
  phone_number: "+32 2 512 29 21",
  category: "belgian"
)

puts "Created #{Restaurant.count} restaurants!"

