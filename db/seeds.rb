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
Restaurant.destroy_all

# 2. Create the instances 🏗️
puts "Creating restaurants..."
Restaurant.create!(name: "Via Mercato da Bruno", address: "71 Rue Jean Letienne, 62300 Lens", category: "italian")
puts "Created Via Mercato da Bruno"
Restaurant.create!(name: "Le Pain de la Bouche", address: "41 bis Rue de la Gare, 62300 Lens", category: "french")
puts "Le Pain de la Bouche"
Restaurant.create!(name: "Magmatic - Ephemera", address: "11 Parv. Saint-Maurice, 59000 Lille", category: "french")
puts "Magmatic - Ephemera"
Restaurant.create!(name: "Bloempot", address: "22 Rue des Bouchers, 59800 Lille", category: "french")
puts "Bloempot"
Restaurant.create!(name: "Les Fils à Maman", address: "41 Rue de Gand, 59800 Lille", category: "french")
puts "Les Fils à Maman"

# 3. Display a message 🎉
puts "Finished! Created #{Restaurant.count} restaurants."
