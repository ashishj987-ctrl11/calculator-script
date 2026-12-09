# 🧮 Bash Calculator Script (Interactive, CLI & CI-Tested)

A modular, production-grade Bash calculator featuring interactive menus, single-command CLI mode, decimal arithmetic, input validation, calculation logging, and automated GitHub Actions testing.

---

## 🚀 How to Run

### 1. Prerequisites
```bash
sudo apt update && sudo apt install -y bc
```

### 2. Interactive Menu Mode
```bash
chmod +x calculator.sh
./calculator.sh
```

### 3. Single-Command CLI Mode
```bash
./calculator.sh 12.5 + 7.5      # Output: 20
./calculator.sh 10 '*' 4        # Output: 40 (quote * to prevent shell globbing)
./calculator.sh 22 / 7          # Output: 3.1428
```

### 4. Run Automated Unit Tests
```bash
./test_calculator.sh
```

---

## 🛠️ Key Commands Used & Their Importance

| Command / Syntax | Where Used | Why It Is Important |
| :--- | :--- | :--- |
| `#!/usr/bin/env bash` | Line 1 (Shebang) | Ensures portability across different Linux distributions by locating `bash` dynamically via `$PATH` instead of hardcoding `/bin/bash`. |
| `set -euo pipefail` | Script header | **Strict Mode:** `-e` exits immediately if any command fails, `-u` blocks uninitialized variables, and `-o pipefail` catches errors inside piped commands. |
| `bc -l` | Math functions | Bash natively only supports integer math (`$((5/2))` gives `2`). `bc` (Basic Calculator) enables accurate floating-point decimal precision. |
| `sed` | `format_result()` | Stream editor used with regular expressions to clean up trailing zeros (e.g., turning `15.0000` into `15` and `.5` into `0.5`). |
| `[[ "$1" =~ ^-?[0-9]+... ]]` | `is_number()` | Regex pattern matching inside Bash's `[[ ]]` test construct to validate user input before running calculations. |
| `command -v bc` | `main()` | POSIX-compliant way to verify a required CLI tool is installed before executing the script. |
| `read -rp` | Interactive menu | Prompts the user (`-p`) while preserving backslashes (`-r`) safely. |
| `chmod +x` | Terminal setup | Grants execute permissions on Linux files so scripts can be run directly (`./calculator.sh`). |

---

## 📚 Core Bash Fundamentals Demonstrated

1. **Functions & Modular Design:** Breaking math operations (`add`, `divide`), validation (`is_number`), and logging (`log_history`) into reusable functions makes scripts readable and testable.
2. **Exit Codes (`return 0` vs `return 1`):** Returning non-zero exit codes on errors (like division by zero) allows CI/CD tools and calling scripts to detect failures automatically.
3. **Standard Output (`stdout`) vs. Standard Error (`stderr`):** Valid results print to `stdout`, while error messages redirect to `stderr` (`>&2`) so pipelines don't accidentally treat error text as math output.
4. **Dual-Mode Argument Parsing (`$#`, `$@`):** Checking `$#` (argument count) lets one script serve both human users (interactive menu) and automation pipelines (CLI arguments).
5. **Continuous Integration (GitHub Actions):** Every `git push` triggers `.github/workflows/ci.yml` on an Ubuntu runner to execute `test_calculator.sh` automatically.
