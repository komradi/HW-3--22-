#!/usr/bin/env ruby

# Demo script - shows game mechanics programmatically
require_relative 'tamagotchi'

puts "═" * 50
puts "TAMAGOTCHI GAME MECHANICS DEMO"
puts "═" * 50
puts

# Create a pet
pet = Tamagotchi.new("Demo")

puts "Initial state:"
puts pet.status
puts

# Simulate feeding
puts "🍖 Feeding the pet..."
puts pet.feed
sleep 1
puts pet.status
puts

# Simulate playing
puts "🎾 Playing with the pet..."
puts pet.play
sleep 1
puts pet.status
puts

# Simulate time passing (update cycles)
3.times do
  puts "⏰ Time passes..."
  pet.update_cycle
  sleep 1
end
puts pet.status
puts

# Simulate sleeping
puts "😴 Letting the pet sleep..."
puts pet.sleep
sleep 1
puts pet.status
puts

puts "═" * 50
puts "Demo complete! Run 'ruby game.rb' to play!"
puts "═" * 50
