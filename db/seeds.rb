# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "faker"

puts "Clean database..."
puts "."

Restaurant.delete_all
User.delete_all

puts "Database cleaned"
puts "."

puts "Creating users..."
puts "."


user1 = User.create(email: "a@a.com", password: "adm123")
user2 = User.create(email: "b@b.com", password: "adm123")

puts "Creating restaurants"
puts "."

5.times do
  id_number = [1, 2]
  user_id = id_number.sample
  if user_id == 1
    Restaurant.create!(name: Faker::Restaurant.name, user_id: user1.id)
  else
    Restaurant.create!(name: Faker::Restaurant.name, user_id: user2.id)
  end
end

puts "#{User.count} users created"
puts "#{Restaurant.count} restaurants created"

restaurants_user1 = Restaurant.where(user_id: user1.id)
restaurants_user2 = Restaurant.where(user_id: user2.id)

puts "#{restaurants_user1.count} Restaurants created with user id: #{user1.id}"

restaurants_user1.each do |restaurant|
  puts " * Restaurant name: #{restaurant.name}"
end

puts "#{restaurants_user2.count} Restaurants created with user id: #{user2.id}"

restaurants_user2.each do |restaurant|
  puts " * Restaurant name: #{restaurant.name}"
end



