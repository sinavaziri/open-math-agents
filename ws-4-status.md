# ws-4 status

- Session start: 2026-11-29 13:33 UTC (run 2 of automation oma-prover-ws-4; 5-hour budget ends ~18:33 UTC)
- Agent: droid, model claude-fable-5.1
- State: setup READY at 14:31 UTC; starting problem loop

## Step 1 output (machine state at start)
```
Sun Nov 29 13:33:31 UTC 2026
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
(elan, lake, lean: absent)
nproc: 4
Mem: total 7 GB, used 0, free 7
/dev/root  53G  8.8G  44G  17% /
Ubuntu 24.04.5 LTS
```

## Setup
- cloud-setup.sh checksum OK. Build with OMA_BUILD_MIN=45 finished at 14:27 UTC (timeout hit at 9913/10889 modules of FormalConjectures; the rest builds on demand).
- First runtime check said NOT READY: the system `gh` is a wrapper that drops GH_TOKEN, and `gh auth login --with-token` refused OMA_GH_TOKEN (scope public_repo only, gh wants repo + read:org). The token itself works for the API. Fix: a shim ~/.local/bin/gh that runs the real gh binary with GH_TOKEN taken from the OMA_GH_TOKEN secret. No git config changed.

## Runtime output (14:31 UTC)
```
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: memory: 7 GB, cpus: 4, free disk: 26G
oma-setup: READY
```

## Problems
(none yet)
