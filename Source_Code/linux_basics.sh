#!/usr/bin/env bash
# Linux Basics Practical Assignment
# Runs the seven command demonstrations in this project directory.
# Run from any directory with: bash Source_Code/linux_basics.sh
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
cd "$PROJECT_ROOT"

for utility in zip unzip wget; do
  if ! command -v "$utility" >/dev/null 2>&1; then
    printf 'Missing required utility: %s\n' "$utility" >&2
    printf 'Install with: sudo apt update && sudo apt install zip unzip wget -y\n' >&2
    exit 1
  fi
done

printf '\n=== 1. Create directory, create file, and rename it ===\n'
mkdir -p test_dir
if [[ ! -e test_dir/example.txt && ! -e test_dir/renamed_example.txt ]]; then
  touch test_dir/example.txt
fi
if [[ -e test_dir/example.txt ]]; then
  mv test_dir/example.txt test_dir/renamed_example.txt
fi
ls -l test_dir

printf '\n=== 2. View /etc/passwd ===\n'
cat /etc/passwd
printf '\n--- First five lines ---\n'
head -n 5 /etc/passwd
printf '\n--- Last five lines ---\n'
tail -n 5 /etc/passwd
printf '\n--- Total line count ---\n'
wc -l /etc/passwd

printf '\n=== 3. Search for root ===\n'
grep "root" /etc/passwd
grep -n "root" /etc/passwd

printf '\n=== 4. Zip and unzip test_dir ===\n'
# Recreate this generated archive so stale entries cannot remain from an older run.
rm -f test_dir.zip
zip -r test_dir.zip test_dir
rm -rf unzipped_dir
mkdir -p unzipped_dir
unzip test_dir.zip -d unzipped_dir
tree test_dir unzipped_dir 2>/dev/null || find test_dir unzipped_dir -print

printf '\n=== 5. Download a text file with wget ===\n'
wget --output-document=sample.txt https://www.gnu.org/robots.txt
ls -lh sample.txt
head -n 5 sample.txt

printf '\n=== 6. Set read-only permissions ===\n'
# Use the native Linux home filesystem for a reliable chmod demonstration under WSL.
SECURE_FILE="${HOME}/secure.txt"
if [[ -e "$SECURE_FILE" ]]; then
  chmod u+w "$SECURE_FILE" || true
fi
: > "$SECURE_FILE"
chmod 444 "$SECURE_FILE"
ls -l "$SECURE_FILE"

printf '\n=== 7. Export an environment variable ===\n'
export MY_VAR="Hello, Linux!"
echo "$MY_VAR"
printenv MY_VAR
bash -c 'echo "$MY_VAR"'

printf '\nAll seven command demonstrations completed.\n'
