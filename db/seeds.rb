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

puts "Creating restaurants..."
dishoom = {name: "Dishoom", address: "7 Boundary St, London E2 7JE", phone_number: '456658745', category: 'chinese'}
pizza_east =  {name: "Pizza East", address: "56A Shoreditch High St, London E1 6PQ", phone_number: '554687945', category: 'italian'}
best_hamburguer = {name: "Best Hamburguer", address: "15 Boundary St, London E2 7JE", phone_number: '448596879', category: 'french'}
dogao_da_esquina = {name: "Dogão da Esquina", address: "21 Boundary St, London E2 7JE", phone_number: '66521456985', category: 'belgian'}
ozaka_sushi = {name: "Ozaka Sushi", address: "144 Boundary St, London E2 7JE", phone_number: '885469587', category: 'japanese'}

[dishoom, pizza_east, best_hamburguer, dogao_da_esquina, ozaka_sushi].each do |attributes|
  restaurant = Restaurant.create!(attributes)
  puts "Created #{restaurant.name}"
end
puts "Finished!"
