#!/usr/bin/env bash
# Preview what syncing with upstream kickstart.nvim would do. Read-only: never touches your working tree.
# Usage: scripts/sync-check.sh [your-branch]   (default: current branch)
set -euo pipefail

UPSTREAM_URL=https://github.com/nvim-lua/kickstart.nvim.git
BRANCH=${1:-$(git rev-parse --abbrev-ref HEAD)}

git remote get-url upstream >/dev/null 2>&1 || git remote add upstream "$UPSTREAM_URL"
git fetch upstream --quiet

RANGE="$BRANCH..upstream/master"
NEW=$(git rev-list --count "$RANGE")
echo "== $NEW new upstream commit(s) not in '$BRANCH' =="
[ "$NEW" -eq 0 ] && { echo "Up to date."; exit 0; }

echo; echo "== New commits =="
git log --no-merges --format='%h %ad %s' --date=short "$RANGE"

echo; echo "== Files changed upstream =="
git diff --stat "$BRANCH...upstream/master"

echo; echo "== Highlights (plugins / options / keymaps touched) =="
git diff "$BRANCH...upstream/master" -U0 -- init.lua lua \
  | grep -E '^[+-]' | grep -E "vim\.pack\.add|vim\.o\.|vim\.opt\.|vim\.g\.|keymap\.set|require 'kickstart" || echo "(none)"

echo; echo "== Conflict dry-run =="
if OUT=$(git merge-tree --write-tree --name-only "$BRANCH" upstream/master 2>&1); then
  echo "CLEAN: merge would apply without conflicts."
else
  echo "CONFLICTS in:"
  echo "$OUT" | sed -n '2,/^$/p' | sed '/^$/d'
fi

echo; echo "To apply: git merge upstream/master   (or: git rebase upstream/master)"
