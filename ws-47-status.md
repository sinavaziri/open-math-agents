# ws-47 status

Session start (this run): 2026-11-29 13:47 UTC
Automation: oma-prover-ws-47 (Factory droid, scheduled every 6h)
Model: claude-sonnet-5 (OMA_MODEL=claude-sonnet-5)

## Step 1 — environment check
```
git curl python3 gh present (elan/lake/lean not yet installed)
nproc: 4
free -g: total 7, used 0, free 7
df -h ~: 53G total, 8.7G used, 44G free (17%)
```

## Setup

- cloud-setup.sh checksum verified OK.
- Setup started in background (`OMA_BUILD_MIN=45 bash ~/cloud-setup.sh`) at 13:47 UTC.
- Progress so far: installed elan; cloned lefttosolve2/open-math-agents into ~/open-math-agents (origin = sinavaziri/open-math-agents); now fetching formal-conjectures + Mathlib cache / building.
- Runtime check not yet run; will update this file once setup finishes (READY/NOT READY) and before taking a problem.

_This status will be updated as setup completes and problems are taken/finished/released._
