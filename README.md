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

---

## 🔗 Real-World DevOps References & Cheat Sheets (No Memorization Needed!)

In real-world DevOps work, engineers don't memorize every Bash flag or regex—they use trusted references and linters:

### 📖 Official Manuals & Guides
* **[GNU Bash Reference Manual](https://gnu.org):** The official documentation for Bash syntax, built-ins, and parameter expansion.
* **[GNU `bc` Manual](https://gnu.org):** Official guide for `bc` scale, math libraries (`-l`), and precision rules.
* **[Google Shell Style Guide](https://github.io):** Industry-standard best practices for writing clean, maintainable production shell scripts.

### ⚡ Quick Cheat Sheets & Interactive Helpers
* **[Devhints.io Bash Cheat Sheet](https://devhints.io):** The fastest one-page lookup for `if` conditions, string manipulation, loops, and `[[ ]]` operators.
* **[ExplainShell.com](https://explainshell.com):** Paste any confusing Linux/Bash command to see every flag broken down visually.
* **[Regex101.com](https://regex101.com):** Interactive tool to build and test regular expressions (like our number validation regex) without guessing.

### 🛡️ Automated Linters & CI References
* **[ShellCheck (Static Analysis Tool)](https://shellcheck.net):** Paste your script (or run `shellcheck calculator.sh` in CI) to automatically catch quoting bugs, syntax pitfalls, and edge cases.
* **[GitHub Actions Documentation](https://github.com):** Official reference for workflow YAML syntax (`on: push`, `runs-on`, `steps`).

---

## 📚 Citations & Standards Referenced
1. **Strict Mode (`set -euo pipefail`):** Popularized as the *Unofficial Bash Strict Mode* by Aaron Maxwell ([redsymbol.net](http://redsymbol.net)).
2. **POSIX Portability (`#!/usr/bin/env bash` & `command -v`):** Based on IEEE Std 1003.1 (POSIX) shell utility standards ([pubs.opengroup.org](https://opengroup.org)).
