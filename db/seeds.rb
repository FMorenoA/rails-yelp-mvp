# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# 1. Clean the database 🗑️
puts "Cleaning database..."
Restaurant.destroy_all

# 2. Create the instances 🏗️
puts "Creating restaurants..."
Restaurant.create!(name: "Sushix", address: "Paris", category: "chinese", phone_number: "1234")
puts "Created Sushix"
Restaurant.create!(name: "Pizza East", address: "Lyon", category: "italian", phone_number: "3456")
puts "Created Pizza East"
Restaurant.create!(name: "Alberto's", address: "Marseille", category: "japanese", phone_number: "5678")
puts "Created Alberto's"
Restaurant.create!(name: "Thinner", address: "Nantes", category: "french", phone_number: "7890")
puts "Created Thinner"
Restaurant.create!(name: "Goo", address: "Lille", category: "belgian", phone_number: "4422")
puts "Created Goo"

# 3. Display a message 🎉
puts "Finished! Created #{Restaurant.count} restaurants."
