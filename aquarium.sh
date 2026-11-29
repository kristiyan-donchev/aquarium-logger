#!/bin/bash
# aquarium.sh - Aquarium water test logger
# Author: Kristiyan Donchev, CS 193

add_reading() {
    echo "(add is not built yet)"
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
