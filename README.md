# 🧮 Bash Calculator Script

A modular, menu-driven CLI calculator written in Bash featuring decimal precision (`bc`), input validation, error handling, and persistent calculation history.

## ✨ Features
* **Core Operations:** Addition (`+`), Subtraction (`-`), Multiplication (`*`), Division (`/`), Modulus (`%`), and Exponent/Power (`^`).
* **Decimal Precision:** Uses `bc` for floating-point arithmetic.
* **Input Validation & Safety:** Rejects non-numeric inputs and prevents division/modulus by zero.
* **Calculation History:** Logs timestamped results to `calc_history.log` with built-in view and clear options.

## 🚀 Usage

1. **Install dependency (Ubuntu/Debian):**
   ```bash
   sudo apt update && sudo apt install -y bc
   ```
2. **Make executable and run:**
   ```bash
   chmod +x calculator.sh
   ./calculator.sh
   ```
