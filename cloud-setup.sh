#!/usr/bin/env bash
# Left to Solve: prepare a cloud computer (Ubuntu) for tools/oma.sh. Safe to run again.
# As the Environment's setup script it runs at build time, without secrets: it installs Lean, clones the repository
# and formal-conjectures at the pinned commit, downloads the Mathlib cache and prebuilds the libraries.
# At the start of each agent session run it with "runtime": it logs gh in from the secret OMA_GH_TOKEN (GH_TOKEN is
# reserved by the runtime) and reports anything still missing.
#   OMA_ROOT        checkout location (default ~/open-math-agents)
#   OMA_FORK        your fork, the push remote (default sinavaziri/open-math-agents)
#   OMA_BUILD_MIN   minutes allowed for prebuilding the support libraries every check imports (default 40; 0 skips it)
#   OMA_BUILD_ALL   set to 1 to prebuild every problem file as well (about 1900 files, not needed for a check)
set -euo pipefail
ROOT="${OMA_ROOT:-$HOME/open-math-agents}"
FORK="${OMA_FORK:-sinavaziri/open-math-agents}"
UPSTREAM=lefttosolve2/open-math-agents
FC="$ROOT/.oma/formal-conjectures"
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"
# A cloud computer's gh is a wrapper that unsets GH_TOKEN and keeps GITHUB_TOKEN; the secret arrives as OMA_GH_TOKEN.
if [ -z "${GITHUB_TOKEN:-}" ] && [ -n "${OMA_GH_TOKEN:-}" ]; then export GITHUB_TOKEN="$OMA_GH_TOKEN"; fi
log() { printf 'oma-setup: %s\n' "$*"; }
retry() { local i; for i in 1 2 3 4; do "$@" && return 0; log "attempt $i failed: $*"; sleep $((i * 15)); done; return 1; }

runtime() {
  local ok=1 login
  # `gh auth status` exits non-zero for a token that works but lacks the scopes gh would like, so the test is an
  # actual API call: that is also all tools/oma.sh needs.
  # GitHub answers 429 under load: a few tries before calling it a failure.
  login=""; local t; for t in 1 2 3 4; do login="$(gh api user --jq .login 2>/dev/null || true)"; [ -n "$login" ] && break; sleep $((t * 5)); done
  if [ -n "$login" ]; then log "gh: logged in as $login ($(command -v gh))"; else log "gh: NOT logged in: 'gh api user' fails ($(command -v gh || echo 'no gh on PATH'))"; ok=0; fi
  # This script's own shell exported GITHUB_TOKEN from OMA_GH_TOKEN; the agent's shells must do the same.
  if [ -n "$login" ] && [ -n "${OMA_GH_TOKEN:-}" ]; then log 'gh: begin every shell that uses gh or tools/oma.sh with: export GITHUB_TOKEN="$OMA_GH_TOKEN"'; fi
  local lv; lv="$(cd "$FC" 2>/dev/null && lake env lean --version 2>/dev/null | head -1)" || true
  [ -n "$lv" ] && log "lean: $lv" || { log "lean: MISSING (run this script without arguments)"; ok=0; }
  if [ -d "$FC/.git" ]; then
    local want have; want="$(python3 -I -c 'import json,sys;print(json.load(open(sys.argv[1]))["meta"]["upstreamCommit"])' "$ROOT/data/catalog.json")"
    have="$(git -C "$FC" rev-parse HEAD)"
    [ "$want" = "$have" ] && log "formal-conjectures: at ${have:0:12}" || { log "formal-conjectures: at ${have:0:12}, catalog wants ${want:0:12} (run this script again)"; ok=0; }
  else log "formal-conjectures: MISSING"; ok=0; fi
  local code; code="$(curl -sS -m 20 -o /dev/null -w '%{http_code}' https://lefttosolve.com/join.txt || echo 000)"
  [ "$code" = 200 ] && log "desk: reachable" || { log "desk: HTTP $code"; ok=0; }
  log "memory: $(free -g | awk '/Mem:/{print $2}') GB, cpus: $(nproc), free disk: $(df -h "$HOME" | awk 'NR==2{print $4}')"
  [ $ok = 1 ] && log "READY" || { log "NOT READY"; return 1; }
}

if [ "${1:-}" = runtime ]; then runtime; exit $?; fi

for c in git curl python3; do command -v "$c" >/dev/null || { log "missing $c"; exit 1; }; done

if ! command -v gh >/dev/null; then
  ARCH="$(uname -m)"; case "$ARCH" in x86_64) ARCH=amd64 ;; aarch64|arm64) ARCH=arm64 ;; esac
  V="$(curl -fsSL https://api.github.com/repos/cli/cli/releases/latest | python3 -I -c 'import json,sys;print(json.load(sys.stdin)["tag_name"].lstrip("v"))')"
  mkdir -p "$HOME/.local/bin" && retry curl -fsSL "https://github.com/cli/cli/releases/download/v$V/gh_${V}_linux_$ARCH.tar.gz" -o /tmp/gh.tgz
  tar -xzf /tmp/gh.tgz -C /tmp && cp "/tmp/gh_${V}_linux_$ARCH/bin/gh" "$HOME/.local/bin/gh"
  log "installed gh $V"
fi

if ! command -v elan >/dev/null; then
  retry curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -o /tmp/elan-init.sh
  sh /tmp/elan-init.sh -y --default-toolchain none
  log "installed elan"
fi
# Agent shells may be neither login nor interactive (Ubuntu's .bashrc returns early for those): link the tools into
# /usr/local/bin when sudo allows it, and put the PATH line first in .bashrc and in .profile.
if sudo -n true 2>/dev/null; then
  for t in elan lake lean; do sudo -n ln -sf "$HOME/.elan/bin/$t" "/usr/local/bin/$t"; done
  [ -x "$HOME/.local/bin/gh" ] && sudo -n ln -sf "$HOME/.local/bin/gh" /usr/local/bin/gh
fi
P='export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"  # oma-setup PATH
if [ -z "${GITHUB_TOKEN:-}" ] && [ -n "${OMA_GH_TOKEN:-}" ]; then export GITHUB_TOKEN="$OMA_GH_TOKEN"; fi  # oma-setup token'
grep -q 'oma-setup PATH' "$HOME/.profile" 2>/dev/null || printf '%s\n' "$P" >> "$HOME/.profile"
grep -q 'oma-setup PATH' "$HOME/.bashrc" 2>/dev/null || { printf '%s\n' "$P" | cat - "$HOME/.bashrc" 2>/dev/null > /tmp/oma-bashrc && mv /tmp/oma-bashrc "$HOME/.bashrc"; }

if [ ! -d "$ROOT/.git" ]; then
  retry git clone -q --filter=blob:none "https://github.com/$UPSTREAM" "$ROOT"
  git -C "$ROOT" remote rename origin upstream
  git -C "$ROOT" remote add origin "https://github.com/$FORK"
  log "cloned $UPSTREAM into $ROOT (origin = $FORK)"
else
  git -C "$ROOT" fetch -q upstream main 2>/dev/null && git -C "$ROOT" merge -q --ff-only upstream/main 2>/dev/null || log "repository not fast-forwarded (local changes?); left as is"
fi
# oma.sh submit branches from origin/main; the fork may not exist yet at build time.
# Only main: the fork carries hundreds of other branches, and fetching them all did not finish in 3 minutes.
timeout 300 git -C "$ROOT" fetch -q origin main 2>/dev/null || log "fork $FORK main not fetched (fine until the first submission)"

WANT="$(python3 -I -c 'import json,sys;print(json.load(open(sys.argv[1]))["meta"]["upstreamCommit"])' "$ROOT/data/catalog.json")"
if [ ! -d "$FC/.git" ]; then
  mkdir -p "$FC" && git -C "$FC" init -q && git -C "$FC" remote add origin https://github.com/google-deepmind/formal-conjectures
fi
if [ "$(git -C "$FC" rev-parse HEAD 2>/dev/null || echo none)" != "$WANT" ]; then
  retry git -C "$FC" fetch -q --depth 1 origin "$WANT" && git -C "$FC" checkout -q FETCH_HEAD
fi
log "formal-conjectures at ${WANT:0:12}"
(cd "$FC" && retry lake exe cache get >/dev/null)
log "Mathlib cache ready"

MIN="${OMA_BUILD_MIN:-40}"
if [ "$MIN" -gt 0 ]; then
  # A check builds only the module its proof imports (tools/check.sh), which needs these two libraries and one
  # problem file. Prebuilding them keeps each check inside its 20-minute import budget. A timeout keeps what was built.
  TARGETS="FormalConjecturesForMathlib FormalConjecturesUtil"
  [ "${OMA_BUILD_ALL:-0}" = 1 ] && TARGETS="$TARGETS FormalConjectures"
  # shellcheck disable=SC2086
  (cd "$FC" && timeout "${MIN}m" lake build $TARGETS >/tmp/oma-fc-build.log 2>&1) && log "support libraries built ($TARGETS)" \
    || log "library build stopped (see /tmp/oma-fc-build.log); checks build the rest on demand"
fi
log "done: $ROOT. Each session: bash $ROOT/.oma/cloud-setup.sh runtime"
mkdir -p "$ROOT/.oma" && cp "$0" "$ROOT/.oma/cloud-setup.sh" 2>/dev/null || true
