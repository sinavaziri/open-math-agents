#!/usr/bin/env bash
# Left to Solve: write one file to a branch of the fork through the GitHub API. A plain `git push` from a cloud
# computer is rejected there (GH007, private commit email); an API write is committed by GitHub for the signed-in user.
# Creates the branch from the fork's main when it does not exist. Prints the new commit's SHA.
#   oma-put.sh <branch> <path in the repository> <local file> [commit message]
#   OMA_FORK        the repository to write to (default sinavaziri/open-math-agents)
#   OMA_PUT_TRIES   attempts before giving up (default 8)
#   OMA_PUT_WAIT    seconds added to the pause before each further attempt (default 10: 10 s, 20 s, 30 s, ...)
# GitHub often answers 429 or 403 "timed out" under load. Every step is retried, and the file is written only when
# its current version is known: either its blob SHA, or a 404 saying it does not exist yet. A read that failed for any
# other reason never leads to a write without a SHA (GitHub would refuse it, or it would hide a real error).
set -euo pipefail
[ $# -ge 3 ] || { echo "usage: oma-put.sh <branch> <path in the repository> <local file> [commit message]" >&2; exit 2; }
REPO="${OMA_FORK:-sinavaziri/open-math-agents}"
BR="$1"; DEST="$2"; SRC="$3"; MSG="${4:-update $2}"
[ -f "$SRC" ] || { echo "oma-put: no such file: $SRC" >&2; exit 1; }
case "$BR" in oma-status/*|oma-ready/*|oma-setup) ;; *) echo "oma-put: refused, branch must be oma-status/*, oma-ready/* or oma-setup: $BR" >&2; exit 1 ;; esac
# A cloud computer's gh is a wrapper that unsets GH_TOKEN and keeps GITHUB_TOKEN.
if [ -z "${GITHUB_TOKEN:-}" ] && [ -n "${OMA_GH_TOKEN:-}" ]; then export GITHUB_TOKEN="$OMA_GH_TOKEN"; fi
TRIES="${OMA_PUT_TRIES:-8}"; WAIT="${OMA_PUT_WAIT:-10}"
ENC="$(python3 -I -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$DEST")"
ERR="$(mktemp)"; trap 'rm -f "$ERR"' EXIT
# call <gh api arguments>: 0 with the answer on stdout; 4 when GitHub answers 404; 1 for any other failure.
call() { if gh api "$@" 2>"$ERR"; then return 0; fi; if grep -q 'HTTP 404' "$ERR"; then return 4; fi; return 1; }
note() { echo "oma-put: try $i of $TRIES: $1 failed: $(head -c 240 "$ERR" | tr '\n' ' ')" >&2; }
for i in $(seq 1 "$TRIES"); do
  [ "$i" = 1 ] || sleep $(( WAIT * (i - 1) ))
  rc=0; call "repos/$REPO/git/ref/heads/$BR" >/dev/null || rc=$?
  if [ "$rc" = 4 ]; then
    rc=0; BASE="$(call "repos/$REPO/git/ref/heads/main" --jq .object.sha)" || rc=$?
    [ "$rc" = 0 ] || { note "lookup of the fork's main"; continue; }
    rc=0; call -X POST "repos/$REPO/git/refs" -f ref="refs/heads/$BR" -f sha="$BASE" >/dev/null || rc=$?
    [ "$rc" = 0 ] || { note "creation of branch $BR"; continue; }
  elif [ "$rc" != 0 ]; then note "lookup of branch $BR"; continue
  fi
  rc=0; SHA="$(call "repos/$REPO/contents/$ENC?ref=$BR" --jq .sha)" || rc=$?
  if [ "$rc" = 4 ]; then SHA=""; elif [ "$rc" != 0 ]; then note "read of the file's current version"; continue; fi
  rc=0; OUT="$(python3 -I -c 'import base64, json, sys
src, msg, br, sha = sys.argv[1:5]
d = {"message": msg, "branch": br, "content": base64.b64encode(open(src, "rb").read()).decode()}
if sha: d["sha"] = sha
print(json.dumps(d))' "$SRC" "$MSG" "$BR" "$SHA" | call -X PUT "repos/$REPO/contents/$ENC" --input - --jq .commit.sha)" || rc=$?
  if [ "$rc" = 0 ] && [ -n "$OUT" ]; then echo "$OUT"; exit 0; fi
  note "write"
done
echo "oma-put: gave up after $TRIES tries; nothing more was written" >&2
exit 1
