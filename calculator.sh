#!/usr/bin/env bash
# ==============================================================================
# Script Name: calculator.sh
# Description: Interactive & CLI Bash Calculator with validation, logging, & tests
# ==============================================================================

set -euo pipefail

HISTORY_FILE="calc_history.log"

# --- Core Math Functions ---
format_result() {
    sed 's/^\./0./; s/^-\./-0./; s/\(\.[0-9]*[1-9]\)0*$/\1/; s/\.0*$//'
}

add()      { echo "scale=4; $1 + $2" | bc -l | format_result; }
subtract() { echo "scale=4; $1 - $2" | bc -l | format_result; }
multiply() { echo "scale=4; $1 * $2" | bc -l | format_result; }
power()    { echo "scale=4; $1 ^ $2" | bc -l | format_result; }

divide() {
    if (( $(echo "$2 == 0" | bc -l) )); then
        echo "Error: Division by zero is not allowed." >&2
        return 1
    fi
    echo "scale=4; $1 / $2" | bc -l | format_result
}

modulus() {
    if (( $(echo "$2 == 0" | bc -l) )); then
        echo "Error: Modulus by zero is not allowed." >&2
        return 1
    fi
    echo "$1 % $2" | bc
}

# --- Validation & Logging ---
is_number() {
    [[ "$1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]
}

log_history() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$HISTORY_FILE"
}

calculate() {
    local num1="$1" op="$2" num2="$3"
    if ! is_number "$num1" || ! is_number "$num2"; then
        echo "Error: Invalid numeric input." >&2
        return 1
    fi

    case "$op" in
        +) add "$num1" "$num2" ;;
        -) subtract "$num1" "$num2" ;;
        \*) multiply "$num1" "$num2" ;;
        /) divide "$num1" "$num2" ;;
        %) modulus "$num1" "$num2" ;;
        ^) power "$num1" "$num2" ;;
        *) echo "Error: Unsupported operator '$op'. Use +, -, *, /, %, ^" >&2; return 1 ;;
    esac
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

main() {
    if ! command -v bc &> /dev/null; then
        echo "Error: 'bc' is required. Install with: sudo apt update && sudo apt install -y bc" >&2
        exit 1
    fi

    # CLI Argument Mode: e.g., ./calculator.sh 10 + 5
    if [[ $# -eq 3 ]]; then
        res=$(calculate "$1" "$2" "$3")
        echo "$res"
        log_history "$1 $2 $3 = $res"
        exit 0
    elif [[ $# -gt 0 ]]; then
        echo "Usage: $0 [<num1> <operator> <num2>]" >&2
        exit 1
    fi

    # Interactive Menu Mode
    while true; do
        show_menu
        read -rp "Select an option [0-8]: " choice

        case "$choice" in
            0) echo "Goodbye!"; exit 0 ;;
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
                read -rp "Enter second number: " num2
                case "$choice" in
                    1) op="+" ;; 2) op="-" ;; 3) op="*" ;;
                    4) op="/" ;; 5) op="%" ;; 6) op="^" ;;
                esac
                if res=$(calculate "$num1" "$op" "$num2"); then
                    output="$num1 $op $num2 = $res"
                    echo "✅ Result: $output"
                    log_history "$output"
                fi
                ;;
            *) echo "❌ Invalid option. Please choose 0-8." ;;
        esac
        echo ""
    done
}

main "$@"
