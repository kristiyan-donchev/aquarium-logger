#!/bin/bash
# aquarium.sh - Aquarium water test logger
# Author: Kristiyan Donchev, CS 193
# This script is a simple command-line interface for logging aquarium water test readings.

# Takes in user input for readings including pH, ammonia, nitrite, nitrate, and temperature.
add_reading() {
    local ph=$(read_number "pH")
    local ammonia=$(read_number "Ammonia (ppm)")
    local nitrite=$(read_number "Nitrite (ppm)")
    local nitrate=$(read_number "Nitrate (ppm)")
    local temp=$(read_number "Temperature (F)")
    echo "You entered: pH=$ph ammonia=$ammonia nitrite=$nitrite nitrate=$nitrate temp=$temp"
}

# Validates the input by asking for one number and re-asking until it is valid.
# Error messages go to stderr (>&2) so they are not captured when the caller
# uses $(...) to collect the number printed by echo.
read_number() {
    local prompt="$1"
    local value
    while true; do
        read -r -p "$prompt: " value || return 1
        if [[ "$value" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
            echo "$value"
            return 0
        fi
        echo "Please enter a non-negative number (for example 7.4)." >&2
    done
}

view_readings() {
    echo "(view is not built yet)"
}

show_menu() {
    echo ""
    echo "Aquarium Logger"
    echo "  1) add a reading"
    echo "  2) view readings"
    echo "  3) quit"
}

while true; do
    show_menu
    read -r -p "Choose an option: " choice || break
    case "$choice" in
        1|add) add_reading ;;
        2|view) view_readings ;;
        3|quit) echo "Goodbye."; break ;;
        *) echo "Invalid choice. Enter 1, 2, or 3." ;;
    esac
done
