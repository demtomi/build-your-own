#!/bin/zsh
# Lists the key names in your key file and whether each one has a value.
# Your AI runs this. It prints names and lengths, never a value.
keyfile="${BUSINESS_DIR:-$HOME/business}/.env"
if [ ! -f "$keyfile" ]; then
  print "No key file yet. Save a key with add-key first."
  exit 1
fi
perm=$(stat -f '%Lp' "$keyfile" 2>/dev/null || stat -c '%a' "$keyfile")
[ "$perm" = "600" ] || print "WARNING: the key file can be read by other users (mode $perm). Fix: chmod 600 on it."
count=0
while IFS= read -r line; do
  case "$line" in ''|\#*) continue ;; esac
  name="${line%%=*}"
  val="${line#*=}"; val="${val#[\'\"]}"; val="${val%[\'\"]}"
  if [ -n "$val" ]; then print "$name  SET (${#val} characters)"; else print "$name  EMPTY"; fi
  count=$((count + 1))
done < "$keyfile"
print "$count key(s)."
dir="${keyfile:h}"
if git -C "$dir" rev-parse --git-dir >/dev/null 2>&1; then
  if git -C "$dir" check-ignore -q -- "$keyfile"; then print "Kept out of GitHub: yes"; else print "WARNING: the key file is NOT in .gitignore. Run add-key again or add the line .env to .gitignore."; fi
fi
