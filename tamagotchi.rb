class Tamagotchi
  attr_accessor :name, :hunger, :energy, :mood, :age, :health

  # States range from 0 to 100
  def initialize(name)
    @name = name
    @hunger = 30      # 0 = full, 100 = starving
    @energy = 70      # 0 = exhausted, 100 = full energy
    @mood = 60        # 0 = sad, 100 = happy
    @age = 0          # days
    @health = 80      # 0 = sick, 100 = healthy
    @last_action = nil
  end

  def feed
    if @hunger <= 10
      @mood -= 5
      return "#{@name} isn't hungry! It's upset."
    end

    @hunger = [@hunger - 40, 0].max
    @energy -= 5
    @health = [@health + 2, 100].min
    @mood = [@mood + 5, 100].min

    @last_action = "fed"
    "#{@name} eats happily! Nom nom nom! 🍖"
  end

  def play
    if @energy < 20
      return "#{@name} is too tired to play... Zzz"
    end

    if @hunger > 80
      return "#{@name} is too hungry to play! Feed it first!"
    end

    @mood = [@mood + 30, 100].min
    @energy -= 25
    @hunger += 20
    @health = [@health + 5, 100].min

    @last_action = "played"
    "#{@name} plays happily! 🎾 That was fun!"
  end

  def sleep
    @energy = [@energy + 50, 100].min
    @hunger += 15
    @mood = [@mood + 10, 100].min
    @health = [@health + 10, 100].min

    @last_action = "slept"
    "#{@name} sleeps peacefully... Zzz 💤"
  end

  def status
    hours = age * 24
    status_text = "═" * 50 + "\n"
    status_text += "👶 #{@name.upcase} - Age: #{@age} days (#{hours} hours)\n"
    status_text += "═" * 50 + "\n"
    status_text += "Hunger:  #{hunger_bar} #{@hunger}/100\n"
    status_text += "Energy:  #{energy_bar} #{@energy}/100\n"
    status_text += "Mood:    #{mood_bar} #{@mood}/100\n"
    status_text += "Health:  #{health_bar} #{@health}/100\n"
    status_text += "═" * 50
    status_text
  end

  def display
    ascii_states = {
      happy:   "  ^_^  \n <(  )> \n  /|\\ \n  / \\",
      neutral: "  o_o  \n <(  )> \n  /|\\ \n  / \\",
      sad:     "  T_T  \n <(  )> \n  /|\\ \n  / \\",
      hungry:  "  ._. \n <(  )> \n  /|\\ \n  / \\",
      tired:   "  -_- \n <(  )> \n  /|\\ \n  / \\"
    }

    state = determine_state
    display_text = "\n┌─────────────────┐\n"
    display_text += "│   #{@name.center(15)}│\n"
    display_text += "├─────────────────┤\n"

    ascii_states[state].each_line do |line|
      display_text += "│#{line.chomp.center(17)}│\n"
    end

    display_text += "└─────────────────┘\n"
    display_text
  end

  def update_cycle
    # Simulate time passing - decay of states
    @hunger = [@hunger + 3, 100].min
    @energy = [@energy - 2, 0].max
    @mood = [@mood - 2, 0].max
    @health = [@health - 1, 0].max if @hunger > 80 || @energy < 10
    @age += 1
  end

  private

  def determine_state
    return :happy if @mood >= 70
    return :sad if @mood < 30
    return :hungry if @hunger > 70
    return :tired if @energy < 30
    :neutral
  end

  def hunger_bar
    bar_length = @hunger / 10
    "█" * bar_length + "░" * (10 - bar_length)
  end

  def energy_bar
    bar_length = @energy / 10
    "█" * bar_length + "░" * (10 - bar_length)
  end

  def mood_bar
    bar_length = @mood / 10
    "█" * bar_length + "░" * (10 - bar_length)
  end

  def health_bar
    bar_length = @health / 10
    "█" * bar_length + "░" * (10 - bar_length)
  end

  def is_alive?
    @health > 0 && @hunger < 100 && @energy > -10
  end
end
