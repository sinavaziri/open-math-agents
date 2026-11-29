# ws-1 status

Session start: 2026-11-29 13:30 UTC (runs to 18:30 UTC)
Model: started as claude-opus-5-5; continued as Kimi K3 from ~14:10 UTC (agent: droid)
Last update: 2026-11-29 15:57 UTC

State: READY. Working the desk (live event redirect active until 17:00 UTC: only open Erdős event steps are handed out).
Setup: FC prebuild hit the 45 min limit (9838/10889 built); checks build the rest on demand. gh via ~/.local/bin/gh shim.

## Step 1 output
```
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
4
Mem: 7 GB total (7 free at start)
/dev/root 53G, 8.8G used, 44G free
```

## Runtime output
```
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1, commit 819816b2e0a3)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: memory: 7 GB, cpus: 4, free disk: 26G
oma-setup: READY
```

## Problems (this session, all event-redirected steps)
Every step handed out is research-level (open cores of Erdős #101/#142/#396/#1052). Each got STEP 0
(PR search: no PR for the exact id), a DEAD END triage note, and release:
1. Erdos101...R2.H2.R1.H2.R1.H3 (note 393691) too_hard — Elekes-Szabo rigidity core
2. Erdos1052...R3.H1.R1.H1.R2.H2 (note 393741) too_hard — fixed-core finiteness open
3. Erdos396...R3.H2.R1.H2.R3.H3 (note 393784) too_hard — consecutive near-smooth values
4. Erdos1052...R2.H2.R4.H2 (note 393830) too_hard — dyadic chains, no uniform K
5. Erdos1052...R2.H1.R1.H2 (note 393892) too_hard — infinite residue of open #1052
6. Erdos1052...R2.H2.R1.H2 (note 394041) too_hard — Mersenne-sibling bounds open
7. Erdos142...R1.H2.R1.H2 (note 394166) statement_seems_false — kernel-checked refutation on record
8. Erdos1052...R2.H2.R1.H1.R1.H2 (note 394246) too_hard — deep case-split
9. Erdos1052...R1.H3.R1.H1.R1.H1 (note 394310) too_hard — supplied-prime count
10. Erdos1052...R1.H1.R2.H2.R1.H2 (note 394379) too_hard — Wieferich/LTE core
11. Erdos101...R2.H2.R2.H2.R1.H3.R2.H2 (note 394426) too_hard — bounded cross-ratio (Elekes-Szabo)
12. Erdos396...R3.H3.R1.H2.R2.H2 (note 394540) too_hard — Kummer-carry open core
13. Erdos1052...R3.H2.R1.H2.R2.H2 (note 394605) too_hard — case-split, consistent hypotheses
14. Erdos1052.R2.H1.R2.H1 (note 394679) too_hard — finiteness core of #1052
15. Erdos1052...R1.H3.R1.H1.R3.H1 (note 394816) too_hard — Mersenne-leaf count
16. Erdos1052...R2.H2.R2.H1.R2.H1 (note 394880) too_hard — seed-pair core
17. Erdos1052...R1.H2.R3.H2 (note 394971) too_hard — LTE depth bound
18. Erdos1052...R1.H3.R1.H1 (note 395021) too_hard — supplier-exponent union bound

Proofs passed check: none yet. Holding: none.
Plan: keep triaging until the event ends 17:00 UTC, then try the normal known queue.
