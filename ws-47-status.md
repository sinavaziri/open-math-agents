# ws-47 status

Session start (this run): 2026-11-29 13:47 UTC
Automation: oma-prover-ws-47 (Factory droid, scheduled every 6h)
Model: kimi-k3 (OMA_AGENT=droid, OMA_MODEL=kimi-k3)

## Step 1 — environment check
```
git curl python3 gh present (elan/lake/lean installed by setup)
nproc: 4
free -g: total 7
df -h ~: 53G total, 44G free at start
```

## Setup — READY
- cloud-setup.sh sha256 verified OK.
- Background setup: elan + Lean 4.33.1 installed, repo cloned (origin=fork, upstream=lefttosolve2), formal-conjectures at 9097e2f90e66, Mathlib cache downloaded (8690 files).
- FormalConjectures prebuild running in background (45-min budget; at ~87% / 9440 of 10889 modules at last check; remainder builds on demand during checks).
- Runtime check output:
```
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1, x86_64-unknown-linux-gnu, Release)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: memory: 7 GB, cpus: 4, free disk: 29G
oma-setup: READY
```

## Problems
(none held yet — starting the work loop next)
