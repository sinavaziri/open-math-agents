# oma-prover-ws-2 status

Date: 2026-11-29
Model: Auto Model (exact backend model ID not exposed; configured selection is auto)
Phase: finished, three-problem run limit reached
Repository: /home/factory-user/open-math-agents
Submissions: OFF. No pull requests will be opened.

## Step 1 output
```
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
4
               total        used        free      shared  buff/cache   available
Mem:               7           0           7           0           0           7
/dev/root        53G  8.8G   44G  17% /
```

Setup script SHA-256 matched the required digest.
Setup command exited 0. Runtime output:
```
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: memory: 7 GB, cpus: 4, free disk: 27G
oma-setup: READY
```

Problems taken: 3.
Problems held locally: none.
Proofs checked: 0.

The known queue redirected to a reduction step during the live event.
Desk reports unsolved. The brief records an earlier dead end: a uniform bound
on prime-power factors in the odd part of the 2-adic valuation needs substantial
unitary-perfect-number theory. No proof code copied or changed.
Released first problem as too_hard after posting note #296277. The exact-title
pull request search returned no entries; the broad search had unrelated targets.

Second target: a uniform bound for the repeated-prime part of 2^v2(n)+1.
Desk reports unsolved. Prior checked notes prove helper identities and
obstructions, not this H3. No teammate proof code has been copied.
Released second problem as too_hard with note #296426. Exact-title PR
search returned no entries. No faithful uniform-bound proof was found.

Third target is the arbitrary-length carry-covered window construction.
Desk reports unsolved. PR search includes pre-existing reductions of this
target, including https://github.com/lefttosolve2/open-math-agents/pull/48820.
No proof work started, pending the existing-PR gate.

## Final outcome

1. Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H3.R1.H4.R1.H3.R3.H1.R1.H2:
   released too_hard, note #296277 stored, release returned ok.
2. Erdos1052.erdos_1052.R2.H1.R1.H1.R3.H1.R2.H3.R1.H3:
   released too_hard, note #296426 stored, release returned ok.
3. Erdos396.erdos_396.R3.H2.R1.H2:
   release requested as other under the owner's existing-PR gate.
   Existing open reduction PR: https://github.com/lefttosolve2/open-math-agents/pull/48820.
   This is not a proof of the target, and the desk still reports it unsolved.

The desk entered degraded mode during the third note and release. Both returned:
accepted=true, stored=false, degraded=true. The release response says the lease
will expire when heartbeats stop. Local lease directory is empty. No further
heartbeats will be sent. The server-side release was NOT confirmed stored.

Third note, preserved here because the desk did not store it:
STEP 0 only; no proof work started. Existing open and merged reductions of
the target were found. Conservatively avoided overlap under the owner's PR gate.
Read the brief and prior dead ends; did not copy proof code, repeat the failed
construction, or claim a partial lemma. This was the third problem of the run.

Lean checks run: 0. Passing proofs: 0. Ready branches: none.
No submissions, pull requests, proof-code notes, or git identity changes.
The three generated proof skeletons remain unchanged and are NOT checked proofs.
Only status-branch writes were published via the GitHub API.
