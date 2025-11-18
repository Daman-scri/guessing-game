#!/bin/bash

# Function to count files in current directory
count_files() {
    echo $(ls -1 | wc -l)
}

# Main game function
play_game() {
    local actual_count=$(count_files)
    local guess
    local guessed_correctly=false
    
    echo "🎯 Guessing Game: How many files are in this directory?"
    
    while [[ $guessed_correctly == false ]]; do
        read -p "➡️  Enter your guess: " guess
        
        # Validate input is a number
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "❌ Please enter a valid number."
            continue
        fi
        
        # Check guess
        if [[ $guess -lt $actual_count ]]; then
            echo "📉 Too low! Try again."
        elif [[ $guess -gt $actual_count ]]; then
            echo "📈 Too high! Try again."
        else
            guessed_correctly=true
            echo "🎉 Congratulations! $actual_count is the correct number of files!"
        fi
    done
}

# Start the game
play_game
