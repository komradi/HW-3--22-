# 🎮 Tamagotchi Game in Ruby

A fun and interactive Tamagotchi game written in Ruby! Take care of your digital pet by managing its hunger, energy, and mood.

## Features

✨ **Core Functionality:**
- **Hunger Management**: Feed your pet when it's hungry
- **Energy System**: Play with your pet or let it sleep to manage energy
- **Mood Tracking**: Keep your pet happy by playing with it
- **Health Status**: Monitor overall health based on care
- **Age Counter**: Watch your pet grow over time

🎨 **Visual Interface:**
- ASCII art representation of your pet
- Real-time status bars with visual indicators
- Emoji support for better visuals
- Color-coded menu system
- Pet mood changes based on state

## Requirements

- Ruby 2.7 or higher

## How to Run

### Windows (PowerShell)
```powershell
ruby game.rb
```

### Linux/macOS (Terminal)
```bash
ruby game.rb
```

## Game Controls

1. **Feed** - Reduces hunger, slightly decreases energy
2. **Play** - Increases mood and health, increases hunger and decreases energy
3. **Sleep** - Restores energy, reduces hunger slightly, improves health
4. **Check Status** - View detailed stats
5. **Exit** - Quit the game

## Pet States

Your pet's appearance and behavior changes based on its condition:

- 😊 **Happy** (mood ≥ 70): Pet appears joyful
- 😢 **Sad** (mood < 30): Pet looks unhappy
- 😫 **Hungry** (hunger > 70): Pet needs food
- 😴 **Tired** (energy < 30): Pet needs rest
- 😐 **Neutral**: Default calm state

## Game Over Conditions

The game ends when:
- ❌ **Pet gets too sick**: Health reaches 0 (from malnutrition or neglect)
- ❌ **Pet starves**: Hunger reaches 100
- ❌ **Pet collapses from exhaustion**: Energy drops too low

## Tips for Success

1. 🍖 **Feed regularly** - Don't let hunger exceed 80
2. 💤 **Let it sleep** - Ensure energy stays above 20 for activities
3. 🎾 **Play often** - Increases mood and helps keep pet happy
4. ⚖️ **Balance care** - Feed, play, and sleep in rotation
5. 👀 **Monitor stats** - Check status frequently to catch problems early

## File Structure

```
.
├── game.rb          # Main game loop and interface
├── tamagotchi.rb    # Tamagotchi class definition
└── README.md        # This file
```

## Gameplay Example

```
Your new digital pet is waiting for you!
Take good care of it by feeding, playing, and letting it rest.

What's your pet's name? > Fluffy
🎉 Welcome, Fluffy! Let's take care of you!

[Game displays pet ASCII art and status]

┌─ ACTIONS ─────────────────────────────┐
│  1️⃣  - Feed Fluffy
│  2️⃣  - Play with Fluffy
│  3️⃣  - Let Fluffy sleep
│  4️⃣  - Check status
│  5️⃣  - Exit game
└────────────────────────────────────────┘

What would you like to do? (1-5) >
```

## Stats Explained

- **Hunger** (0-100): 0 = Full, 100 = Starving. Keep below 80.
- **Energy** (0-100): 0 = Exhausted, 100 = Fully rested. Keep above 20 for play.
- **Mood** (0-100): 0 = Sad, 100 = Happy. Playing increases this.
- **Health** (0-100): 0 = Dead, 100 = Perfect. Affected by hunger and sleep.

## Enjoy!

Have fun raising your virtual pet! Remember, consistent care is key to keeping your Tamagotchi happy and healthy. 🐾

---

*Made with ❤️ in Ruby*
