#!/usr/bin/env ruby

require_relative 'tamagotchi'

class TamagotchiGame
  def initialize
    @pet = nil
    @running = true
    @cycle_count = 0
  end

  def run
    clear_screen
    welcome
    
    if @pet
      game_loop
    end
  end

  private

  def welcome
    puts "\n"
    puts "╔═══════════════════════════════════════╗".cyan
    puts "║      🎮 Welcome to TAMAGOTCHI 🎮     ║".cyan
    puts "╚═══════════════════════════════════════╝".cyan
    puts "\n"
    puts "Your new digital pet is waiting for you!"
    puts "Take good care of it by feeding, playing, and letting it rest."
    puts "\n"

    print "What's your pet's name? > "
    name = gets.chomp.strip
    
    if name.empty?
      name = "Tamago"
    end
    
    @pet = Tamagotchi.new(name)
    puts "\n🎉 Welcome, #{@pet.name}! Let's take care of you!\n\n"
    sleep 2
  end

  def game_loop
    while @running
      clear_screen
      display_game_state
      display_menu
      handle_input
      
      # Update pet's state every 3 actions
      @cycle_count += 1
      if @cycle_count >= 3
        @pet.update_cycle
        @cycle_count = 0
      end
      
      check_pet_status
    end
  end

  def display_game_state
    puts @pet.display
    puts @pet.status
    puts "\n"
  end

  def display_menu
    puts "┌─ ACTIONS ─────────────────────────────┐".yellow
    puts "│  1️⃣  - Feed #{@pet.name}".yellow
    puts "│  2️⃣  - Play with #{@pet.name}".yellow
    puts "│  3️⃣  - Let #{@pet.name} sleep".yellow
    puts "│  4️⃣  - Check status".yellow
    puts "│  5️⃣  - Exit game".yellow
    puts "└────────────────────────────────────────┘".yellow
    print "\nWhat would you like to do? (1-5) > "
  end

  def handle_input
    choice = gets.chomp.strip

    case choice
    when '1'
      clear_screen
      puts @pet.feed
      sleep 2
    when '2'
      clear_screen
      puts @pet.play
      sleep 2
    when '3'
      clear_screen
      puts @pet.sleep
      sleep 2
    when '4'
      clear_screen
      puts @pet.status
      puts "\n[Press Enter to continue]"
      gets
    when '5'
      exit_game
    else
      puts "Invalid choice! Please select 1-5."
      sleep 1
    end
  end

  def check_pet_status
    if @pet.health <= 0
      clear_screen
      puts "\n💔 Oh no! #{@pet.name} got too sick and fainted...\n"
      puts "You didn't take good care of your pet!"
      puts "Final stats:"
      puts "  Age: #{@pet.age} days"
      puts "  Health: #{@pet.health}/100"
      puts "\nGame Over!\n\n"
      @running = false
    elsif @pet.hunger >= 100
      clear_screen
      puts "\n💔 Oh no! #{@pet.name} starved to death...\n"
      puts "You should have fed your pet more often!"
      puts "Final stats:"
      puts "  Age: #{@pet.age} days"
      puts "  Hunger: #{@pet.hunger}/100"
      puts "\nGame Over!\n\n"
      @running = false
    elsif @pet.energy <= -10
      clear_screen
      puts "\n💔 Oh no! #{@pet.name} got exhausted and collapsed...\n"
      puts "Your pet needed more rest!"
      puts "Final stats:"
      puts "  Age: #{@pet.age} days"
      puts "  Energy: #{@pet.energy}/100"
      puts "\nGame Over!\n\n"
      @running = false
    end
  end

  def exit_game
    clear_screen
    puts "\n╔═══════════════════════════════════════╗"
    puts "║       Thanks for playing with         ║"
    puts "║          #{@pet.name.center(35)}          ║"
    puts "║           See you soon! 👋            ║"
    puts "╚═══════════════════════════════════════╝\n\n"
    @running = false
  end

  def clear_screen
    system('clear') || system('cls')
  end
end

# Add colors to String class for terminal output
class String
  def cyan
    "\e[36m#{self}\e[0m"
  end

  def yellow
    "\e[33m#{self}\e[0m"
  end

  def red
    "\e[31m#{self}\e[0m"
  end

  def green
    "\e[32m#{self}\e[0m"
  end
end

# Start the game
game = TamagotchiGame.new
game.run
