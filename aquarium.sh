#!/bin/bash
# aquarium.sh - Aquarium water test logger
# Author: Kristiyan Donchev, CS 193
# This script is a simple command-line interface for logging aquarium water test readings.

# Data file lives in the current folder
# .gitignore keeps personal test data out of the repo
DATA_FILE="readings.csv"

# Appends one reading as a CSV line. Arguments: ph ammonia nitrite nitrate temp
save_reading() {
    # Write the header only once, when the file is first created
    if [ ! -f "$DATA_FILE" ]; then
        echo "date,ph,ammonia,nitrite,nitrate,temp" > "$DATA_FILE" || return 1
    fi
    echo "$(date '+%Y-%m-%d %H:%M'),$1,$2,$3,$4,$5" >> "$DATA_FILE"
}

# Takes in user input for readings including pH, ammonia, nitrite, nitrate, and temperature.
add_reading() {
    local ph=$(read_number "pH")
    local ammonia=$(read_number "Ammonia (ppm)")
    local nitrite=$(read_number "Nitrite (ppm)")
    local nitrate=$(read_number "Nitrate (ppm)")
    local temp=$(read_number "Temperature (F)")
    if save_reading "$ph" "$ammonia" "$nitrite" "$nitrate" "$temp"; then
            if save_reading "$ph" "$ammonia" "$nitrite" "$nitrate" "$temp"; then
                echo "Reading saved to $DATA_FILE."
                check_readings "$ph" "$ammonia" "$nitrite" "$nitrate" "$temp"
            else
                echo "Error: could not write to $DATA_FILE." >&2
            fi
    else
        echo "Error: could not write to $DATA_FILE." >&2
    fi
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

# Prints a warning when one value is outside its safe range.
# awk is used because bash cannot compare decimals like 7.4 natively.
# awk exits 0 when the value is out of range, which makes the if-test true.
check_value() {
    local label="$1" value="$2" min="$3" max="$4"
    if awk -v v="$value" -v lo="$min" -v hi="$max" 'BEGIN { exit !(v < lo || v > hi) }'; then
        echo "WARNING: $label $value is outside the safe range ($min to $max)."
    fi
}

# Checks user readings against general freshwater community tank target ranges.
check_readings() {
    check_value "pH" "$1" 6.5 8.0
    check_value "Ammonia (ppm)" "$2" 0 0.25
    check_value "Nitrite (ppm)" "$3" 0 0.25
    check_value "Nitrate (ppm)" "$4" 0 40
    check_value "Temperature (F)" "$5" 72 82
}

# Shows the header plus the 10 most recent readings in aligned columns.
view_readings() {
    # A missing file and a header-only file both mean nothing is logged yet
    if [ ! -f "$DATA_FILE" ] || [ "$(wc -l < "$DATA_FILE")" -le 1 ]; then
        echo "No readings yet. Choose 1 to add one."
        return
    fi
    echo ""
    awk -F, '{ printf "%-17s %-6s %-8s %-8s %-8s %s\n", $1, $2, $3, $4, $5, $6 }' "$DATA_FILE"
}

# Displays the main menu and prompts for a choice.
show_menu() {
    echo ""
    echo "Aquarium Logger"
    echo "  1) add a reading"
    echo "  2) view readings"
    echo "  3) quit"
}

# Main loop: show the menu, read a choice, and call the appropriate function.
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
