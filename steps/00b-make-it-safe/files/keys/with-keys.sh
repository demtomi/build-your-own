#!/bin/zsh
# Runs one command with your keys loaded for that command only.
# Usage: zsh with-keys.sh <command> [arguments]
# The key file is read here and nowhere else, so your AI never opens it.
# If the command's output contains a key value, nothing is shown.
envfile="${BUSINESS_DIR:-$HOME/business}/.env"
[ -f "$envfile" ] || { print -u2 "No key file at $envfile"; exit 1; }
out=$(mktemp) || exit 1
trap 'rm -f "$out"' EXIT
( set -a; . "$envfile"; set +a; "$@" ) >"$out" 2>&1
rc=$?
leak=0
while IFS= read -r line; do
  case "$line" in ''|\#*) continue ;; esac
  val="${line#*=}"; val="${val#[\'\"]}"; val="${val%[\'\"]}"
  if [ ${#val} -ge 6 ] && grep -qF -- "$val" "$out"; then leak=1; fi
done < "$envfile"
if [ "$leak" -eq 1 ]; then
  print -u2 "Blocked: the output contained a key value. Nothing shown."
  exit 1
fi
cat "$out"
exit $rc
