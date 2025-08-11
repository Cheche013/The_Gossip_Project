# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

# Nettoyage simple (optionnel selon ton besoin en dev)
Gossip.delete_all
User.delete_all
City.delete_all

# 10 villes
cities = 10.times.map do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end

# 10 users liés aux villes
users = 10.times.map do
  User.create!(
    first_name:  Faker::Name.first_name,
    last_name:   Faker::Name.last_name,
    description: Faker::Lorem.paragraph(sentence_count: 3),
    email:       Faker::Internet.unique.email,
    age:         rand(16..80),
    city:        cities.sample
  )
end

# 20 gossips liés à un auteur (user)
20.times do
  Gossip.create!(
    title:   Faker::Lorem.sentence(word_count: 3).truncate(50),
    content: Faker::Lorem.paragraph(sentence_count: 5),
    user:    users.sample
  )
end

puts "Seed OK: #{City.count} cities, #{User.count} users, #{Gossip.count} gossips."