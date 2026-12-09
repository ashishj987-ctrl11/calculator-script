#!/usr/bin/env bash
set -euo pipefail

echo "🧪 Running Bash Calculator Unit Tests..."

assert_eq() {
    local actual="$1" expected="$2" desc="$3"
    if [[ "$actual" == "$expected" ]]; then
        echo "✅ PASS: $desc ($actual)"
    else
        echo "❌ FAIL: $desc — expected '$expected', got '$actual'"
        exit 1
    fi
}

assert_eq "$(./calculator.sh 10 + 5)" "15" "Addition"
assert_eq "$(./calculator.sh 10 - 3)" "7" "Subtraction"
assert_eq "$(./calculator.sh 4 '*' 2.5)" "10" "Decimal Multiplication"
assert_eq "$(./calculator.sh 10 / 4)" "2.5" "Decimal Division"
assert_eq "$(./calculator.sh 10 % 3)" "1" "Modulus"
assert_eq "$(./calculator.sh 2 ^ 4)" "16" "Exponentiation"

# Verify division by zero fails safely
if ./calculator.sh 10 / 0 2>/dev/null; then
    echo "❌ FAIL: Division by zero should have failed"
    exit 1
else
    echo "✅ PASS: Division by zero blocked safely"
fi

echo "🎉 All tests passed!"
