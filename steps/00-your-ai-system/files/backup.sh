#!/bin/zsh
# Daily backup of ~/business to its private GitHub repo. Stops on a big file, a possible secret or a conflict.
set -u
REPO="$HOME/business"
LOG="$HOME/Library/Logs/business-backup.log"
GIT=/usr/bin/git
exec >>"$LOG" 2>&1
fail() { print "FAIL: $1"; /usr/bin/osascript -e "display notification \"$1\" with title \"Business backup failed\""; exit 1; }
print -r -- "--- $(date '+%F %T') $(hostname -s)"
cd "$REPO" || fail "folder missing"
big=$(find . -path ./.git -prune -o -type f -size +50M -print | head -5)
[ -n "$big" ] && fail "file over 50 MB: $big"
$GIT add -A
if $GIT diff --cached -U0 | grep -Eq 'sk-[A-Za-z0-9]{20}|sk_live_|ghp_[A-Za-z0-9]{20}|github_pat_|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY'; then
  $GIT reset -q
  fail "possible secret in changes, nothing committed"
fi
$GIT diff --cached --quiet || $GIT commit -q -m "backup $(hostname -s) $(date '+%F %H:%M')"
$GIT pull --rebase -q origin main || { $GIT rebase --abort; fail "conflict with another computer, nothing pushed"; }
$GIT push -q origin main || fail "push refused"
[ "$($GIT rev-parse HEAD)" = "$($GIT ls-remote origin refs/heads/main | cut -f1)" ] || fail "remote does not match"
print "OK $($GIT rev-parse --short HEAD)"
