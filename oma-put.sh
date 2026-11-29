#!/usr/bin/env bash
# Left to Solve: write one file to a branch of the fork through the GitHub API. A plain `git push` from a cloud
# computer is rejected there (GH007, private commit email); an API write is committed by GitHub for the signed-in user.
# Creates the branch from the fork's main when it does not exist. Prints the new commit's SHA.
#   oma-put.sh <branch> <path in the repository> <local file> [commit message]
#   OMA_FORK   the repository to write to (default sinavaziri/open-math-agents)
set -euo pipefail
[ $# -ge 3 ] || { echo "usage: oma-put.sh <branch> <path in the repository> <local file> [commit message]" >&2; exit 2; }
REPO="${OMA_FORK:-sinavaziri/open-math-agents}"
BR="$1"; DEST="$2"; SRC="$3"; MSG="${4:-update $2}"
[ -f "$SRC" ] || { echo "oma-put: no such file: $SRC" >&2; exit 1; }
case "$BR" in oma-status/*|oma-ready/*|oma-setup) ;; *) echo "oma-put: refused, branch must be oma-status/*, oma-ready/* or oma-setup: $BR" >&2; exit 1 ;; esac
ENC="$(python3 -I -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$DEST")"
if ! gh api "repos/$REPO/git/ref/heads/$BR" >/dev/null 2>&1; then
  BASE="$(gh api "repos/$REPO/git/ref/heads/main" --jq .object.sha)"
  gh api -X POST "repos/$REPO/git/refs" -f ref="refs/heads/$BR" -f sha="$BASE" >/dev/null
fi
SHA=""; if OUT="$(gh api "repos/$REPO/contents/$ENC?ref=$BR" --jq .sha 2>/dev/null)"; then SHA="$OUT"; fi
python3 -I -c 'import base64, json, sys
src, msg, br, sha = sys.argv[1:5]
d = {"message": msg, "branch": br, "content": base64.b64encode(open(src, "rb").read()).decode()}
if sha: d["sha"] = sha
print(json.dumps(d))' "$SRC" "$MSG" "$BR" "$SHA" | gh api -X PUT "repos/$REPO/contents/$ENC" --input - --jq .commit.sha
