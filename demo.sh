#!/usr/bin/env bash

# Demonstration script for git-ignore extension
# This script showcases the main features of the extension

set -e

# Colours for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Demo directory
DEMO_DIR=$(mktemp -d)
trap "rm -rf $DEMO_DIR" EXIT

print_header() {
    echo
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo
}

print_command() {
    echo -e "${GREEN}\$ $1${NC}"
}

pause() {
    echo
    read -p "Press Enter to continue..."
}

# Start demonstration
clear
echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════════════╗"
echo "║       Git Ignore Extension - Live Demonstration      ║"
echo "╚══════════════════════════════════════════════════════╝"
echo -e "${NC}"
echo
echo "This demonstration will showcase the key features of the"
echo "git-ignore extension with real examples."
echo
pause

# Setup demo repository
print_header "1. Setting Up Demo Repository"
cd "$DEMO_DIR"
print_command "git init demo-repo && cd demo-repo"
git init demo-repo >/dev/null 2>&1
cd demo-repo
echo "✓ Created demo repository at: $(pwd)"
echo

# Create some sample files
print_command "# Creating sample project structure"
mkdir -p src tests docs build
touch src/main.py src/utils.py
touch tests/test_main.py
touch docs/README.md
touch build/output.log build/cache.tmp
touch .env config.json
touch debug.log error.log
echo "✓ Created sample files and directories"
pause

# Show help
print_header "2. Getting Help"
print_command "git ignore help"
git ignore help | head -20
echo
echo "[... output truncated for brevity ...]"
pause

# Add single pattern
print_header "3. Adding Single Pattern"
print_command "git ignore '*.log'"
git ignore '*.log'
echo
print_command "cat .gitignore"
cat .gitignore
pause

# Add multiple patterns
print_header "4. Adding Multiple Patterns"
print_command "git ignore add build/ '*.tmp' .env"
git ignore add build/ '*.tmp' .env
echo
print_command "cat .gitignore"
cat .gitignore
pause

# Try adding duplicate
print_header "5. Duplicate Detection"
print_command "git ignore add '*.log'"
git ignore add '*.log'
echo
echo "Notice: The extension detected the duplicate pattern"
pause

# List patterns
print_header "6. Listing All Patterns"
print_command "git ignore list"
git ignore list
pause

# Check if files are ignored
print_header "7. Checking File Status"
print_command "git ignore check debug.log build/output.log src/main.py"
git ignore check debug.log build/output.log src/main.py
echo
echo "Files matching patterns are marked as ignored"
pause

# Remove pattern
print_header "8. Removing Patterns"
print_command "git ignore remove '*.tmp'"
git ignore remove '*.tmp'
echo
print_command "git ignore list"
git ignore list
pause

# Demonstrate with tracked files
print_header "9. Warning for Tracked Files"
print_command "git add src/main.py && git commit -m 'Initial commit'"
git add src/main.py >/dev/null 2>&1
git commit -m 'Initial commit' >/dev/null 2>&1
echo "✓ Committed src/main.py"
echo
print_command "git ignore add src/main.py"
git ignore add src/main.py
echo
echo "Notice: Warning about already tracked file"
pause

# Autocomplete demonstration (simulated)
print_header "10. Autocomplete Features (Simulated)"
echo "When you type:"
echo -e "${GREEN}  \$ git ignore add er<TAB>${NC}"
echo
echo "The extension would complete to:"
echo -e "${GREEN}  \$ git ignore add error.log${NC}"
echo
echo "For removing patterns:"
echo -e "${GREEN}  \$ git ignore remove *.l<TAB>${NC}"
echo
echo "Would complete to:"
echo -e "${GREEN}  \$ git ignore remove *.log${NC}"
echo
echo "Common patterns are also suggested:"
echo -e "${GREEN}  \$ git ignore add <TAB>${NC}"
echo
echo "Shows: node_modules/ __pycache__/ .vscode/ etc."
pause

# Show final state
print_header "11. Final Repository State"
print_command "git ignore list"
git ignore list
echo
print_command "ls -la"
ls -la | head -10
echo "[... more files ...]"
echo
print_command "git status --short"
git status --short | head -5
echo "[... more untracked files ...]"
pause

# Conclusion
print_header "Demonstration Complete"
echo "The git-ignore extension provides:"
echo
echo "  ✓ Simple pattern management"
echo "  ✓ Intelligent autocomplete"
echo "  ✓ Duplicate detection"
echo "  ✓ Tracked file warnings"
echo "  ✓ Pattern verification"
echo
echo "To install on your system, run:"
echo "  make install"
echo "or"
echo "  ./install.sh"
echo
echo -e "${GREEN}Thank you for watching the demonstration!${NC}"
echo
