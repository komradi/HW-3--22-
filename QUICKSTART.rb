#!/usr/bin/env ruby
# QUICK START GUIDE - TAMAGOTCHI GAME
# ═════════════════════════════════════════════════════════════

=begin

🚀 QUICK START - 3 STEPS TO PLAY

1. OPEN TERMINAL/POWERSHELL
   - Navigate to the game directory

2. RUN THE GAME
   PowerShell:  ruby game.rb
   Terminal:    ruby game.rb

3. FOLLOW THE PROMPTS
   - Enter your pet's name
   - Choose actions from the menu
   - Keep your pet alive and happy!

═════════════════════════════════════════════════════════════

📊 STAT GUIDE

Hunger    ████░░░░░░ 40/100
Energy    ██████████ 100/100
Mood      ███░░░░░░░ 30/100
Health    ████████░░ 80/100

Keep these in balance:
• Hunger: Feed when high (>70)
• Energy: Play when high (>50), sleep when low (<30)
• Mood: Play to increase happiness
• Health: Sleep & eat well

═════════════════════════════════════════════════════════════

⚠️ DANGER SIGNS

🔴 Health approaching 0   → Your pet is sick!
🔴 Hunger at 100         → Your pet is starving!
🔴 Energy at -10         → Your pet collapsed!

═════════════════════════════════════════════════════════════

💡 PRO TIPS

1. Establish a routine: Feed → Play → Sleep → Repeat
2. Check status often to prevent emergencies
3. Don't feed a full pet (wastes action)
4. Let pet sleep regularly for health boost
5. Balance play sessions to avoid exhaustion

═════════════════════════════════════════════════════════════

🎮 MENU OPTIONS

[1] Feed  - Reduces hunger, uses energy
[2] Play  - Increases mood, uses energy, increases hunger
[3] Sleep - Restores energy, improves health
[4] Status - View detailed information
[5] Exit  - Quit game

═════════════════════════════════════════════════════════════

🔍 OPTIONAL: VIEW DEMO

ruby demo.rb

Shows how the game mechanics work!

═════════════════════════════════════════════════════════════

Have fun! 🐾

=end

puts "Welcome to Tamagotchi! To play, run: ruby game.rb"
