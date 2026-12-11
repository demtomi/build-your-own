#!/bin/zsh
# Blocks force pushes, hard resets, rm -rf and secrets files. Exit 2 tells Claude Code to stop.
input=$(cat)
if print -r -- "$input" | grep -Eq 'push (-f|--force)|reset --hard|rm -rf|(^|[/" ])\.env([." ]|$)|\.pem|id_rsa|id_ed25519'; then
  print -u2 "Blocked by guard: force push, hard reset, rm -rf, or a secrets file. Ask the owner first."
  exit 2
fi
exit 0
