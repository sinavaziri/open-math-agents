# ws-1 status

- Date: 2026-11-29 (UTC)
- Agent: droid · Model: claude-opus-5-5
- Automation: oma-prover-ws-1 (known queue, submissions OFF)

## Step 1: machine before setup
```
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
(elan, lake, lean: not installed)
4
               total        used        free      shared  buff/cache   available
Mem:               7           0           7           0           0           7
/dev/root        53G  8.8G   44G  17% /
```

## Setup
- cloud-setup.sh checksum: OK
- OMA_BUILD_MIN=45 build: Mathlib cache ready; formal-conjectures prebuild stopped at 45 min (9863/10889 built; rest builds on demand)

## Runtime
```
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: memory: 7 GB, cpus: 4, free disk: 27G
oma-setup: READY
```

## Progress
- Note: plain git push is rejected (GH007, the configured commit email is private). Status and ready files are pushed through the GitHub API (commit authored with the account's noreply address); identity not changed.
- Problem 1 (taken ~04:35 UTC): Erdos1052.erdos_1052.R2.H2.R2.H1.R3.H3.R3.H1 (step of a reduction of Erdős #1052). No PR existed. Analysis: p >= 2a+1, so H1 implies a bound on a for fixed c, which is as hard as the open core of the problem. Posted DEAD END note #284796, released (too_hard) ~04:45 UTC.
- Problem 2 (taken ~04:46 UTC): Erdos101.erdos_101.R1.H1.R3.H2.R3.H4.R2.H1 (step of a reduction of Erdős #101). No PR existed; an earlier note already called it too_hard. Confirmed: it needs an algebraic-structure theorem for 4-rich lines that is not known. Posted DEAD END note #285138, released (too_hard) ~04:55 UTC.
- Problem 3 (taken ~04:56 UTC, via next --kind known --level warmup): Erdos1052.erdos_1052.R1.H2.R1.H2.R1.H1.R1.H1.R1.H3.R2.H2.R1.H2.R1.H3. No PR existed; an earlier note already called it too_hard. The conclusion bounds prime factors of v2(n) for fixed t, and nothing in the hypotheses caps them. Posted DEAD END note #285418, released (too_hard) ~05:05 UTC.

## Final (~05:06 UTC)
- Stopped: limit of 3 problems reached. Leases held: none. Proofs passing check: none, so no oma-ready/* branch.
- The known queue currently hands out only deep steps of reductions of open Erdős problems.
