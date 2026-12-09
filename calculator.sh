#!/usr/bin/env bash
# ==============================================================================
# Script Name: calculator.sh
# Description: Interactive & CLI Bash Calculator with input validation & logging
# ==============================================================================

set -euo pipefail

HISTORY_FILE="calc_history.log"

# --- Core Math Functions (using 'bc' for decimal precision) ---
add() {
    echo "scale=4; $1 + $2" | bc -l | sed 's/^\./0./; s/^-\./-0./; s/\.0000$//'
}

subtract() {
    echo "scale=4; $1 - $2" | bc -l | sed 's/^\./0./; s/^-\./-0./; s/\.0000$//'
}

multiply() {
    echo "scale=4; $1 * $2" | bc -l | sed 's/^\./0./; s/^-\./-0./; s/\.0000$//'
}

divide() {
    if (( $(echo "$2 == 0" | bc -l) )); then
        echo "Error: Division by zero is not allowed." >&2
        return 1
    fi
    echo "scale=4; $1 / $2" | bc -l | sed 's/^\./0./; s/^-\./-0./; s/\.0000$//'
}

modulus() {
    if (( $(echo "$2 == 0" | bc -l) )); then
        echo "Error: Modulus by zero is not allowed." >&2
        return 1
    fi
    echo "$1 % $2" | bc
}

power() {
    echo "scale=4; $1 ^ $2" | bc -l | sed 's/^\./0./; s/^-\./-0./; s/\.0000$//'
}

# --- Helper Functions ---
is_number() {
    [[ "$1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]
}

log_history() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$HISTORY_FILE"
}

show_menu() {
    echo "=================================="
    echo "      🧮 BASH CALCULATOR          "
    echo "=================================="
    echo "  1) Addition (+)"
    echo "  2) Subtraction (-)"
    echo "  3) Multiplication (*)"
    echo "  4) Division (/)"
    echo "  5) Modulus (%)"
    echo "  6) Power (^)"
    echo "  7) View Calculation History"
    echo "  8) Clear History"
    echo "  0) Exit"
    echo "=================================="
}

# --- Main Interactive Loop ---
main() {
    # Ensure 'bc' is installed
    if ! command -v bc &> /dev/null; then
        echo "Error: 'bc' is required. Install it with: sudo apt update && sudo apt install -y bc"
        exit 1
    fi

    while true; do
        show_menu
        read -rp "Select an option [0-8]: " choice

        case "$choice" in
            0)
                echo "Goodbye!"
                exit 0
                ;;
            7)
                if [[ -f "$HISTORY_FILE" ]]; then
                    echo "--- Calculation History ---"
                    cat "$HISTORY_FILE"
                else
                    echo "No history found yet."
                fi
                continue
                ;;
            8)
                rm -f "$HISTORY_FILE"
                echo "History cleared."
                continue
                ;;
            1|2|3|4|5|6)
                read -rp "Enter first number: " num1
                if ! is_number "$num1"; then
                    echo "❌ Invalid input: '$num1' is not a valid number."
                    continue
                fi

                read -rp "Enter second number: " num2
                if ! is_number "$num2"; then
                    echo "❌ Invalid input: '$num2' is not a valid number."
                    continue
                fi

                case "$choice" in
                    1) op="+"; res=$(add "$num1" "$num2") ;;
                    2) op="-"; res=$(subtract "$num1" "$num2") ;;
                    3) op="*"; res=$(multiply "$num1" "$num2") ;;
                    4) op="/"; res=$(divide "$num1" "$num2") || continue ;;
                    5) op="%"; res=$(modulus "$num1" "$num2") || continue ;;
                    6) op="^"; res=$(power "$num1" "$num2") ;;
                esac

                output="$num1 $op $num2 = $res"
                echo "✅ Result: $output"
                log_history "$output"
                ;;
            *)
                echo "❌ Invalid option. Please choose 0-8."
                ;;
        esac
        echo ""
    done
}

main "$@"
