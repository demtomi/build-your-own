#!/bin/zsh
# Saves one API key into your key file without showing it on screen.
# Mac: double-click this file in Finder. It opens in Terminal.
# Your AI never runs this file and never sees the key. You paste the key here.
setopt extendedglob
dir="${BUSINESS_DIR:-$HOME/business}"
keyfile="$dir/.env"

if [ ! -t 0 ]; then
  print "This needs a Terminal window. Double-click add-key.command in Finder."
  exit 1
fi

print ""
print "Save an API key"
print "---------------"
print -n "Key name your AI gave you (for example XERO_API_KEY): "
read -r name
name="${name//$'\r'/}"
name="${${name##[[:space:]]#}%%[[:space:]]#}"
name="${name:u}"
if [[ ! "$name" =~ '^[A-Z][A-Z0-9_]*$' ]]; then
  print "That name has spaces or odd characters. Use only letters, numbers and _ . Nothing saved."
  exit 1
fi

print -n "Paste the key and press Enter (nothing will show while you paste): "
read -rs value
print ""
value="${value//$'\r'/}"
value="${${value##[[:space:]]#}%%[[:space:]]#}"
if [ -z "$value" ]; then
  print "Nothing was pasted. Nothing saved."
  exit 1
fi
if [[ "$value" == *"'"* ]]; then
  print "The key contains a ' character, which this file cannot store. Ask your AI. Nothing saved."
  exit 1
fi

mkdir -p "$dir"
touch "$keyfile"
chmod 600 "$keyfile"
tmp=$(mktemp) || exit 1
grep -v "^${name}=" "$keyfile" > "$tmp"
print -r -- "${name}='${value}'" >> "$tmp"
cat "$tmp" > "$keyfile"
rm -f "$tmp"
chmod 600 "$keyfile"

gi="$dir/.gitignore"
if ! grep -qx '.env' "$gi" 2>/dev/null; then
  print '.env' >> "$gi"
  print "Added .env to .gitignore so the key never goes to GitHub."
fi

print "Saved $name (${#value} characters). Only you can read the key file."
print "Go back to your AI and type: key saved"
print ""
print "You can close this window."
