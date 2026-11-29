# oma-prover-ws-3

Date: 2026-11-29
Model: gpt-6.1-sol
State: finished; three-problem limit reached
Repository path: /home/factory-user/open-math-agents
Submissions: OFF.
Held: none (local lease directory verified empty)
Summary: 3 problems taken, 0 checked proofs, 3 released, 0 ready branches created.

## Problem 1

Taken: 2026-11-29T05:25Z.
Target: a uniform bound on gcds between the odd repeated-prime core of a unitary
perfect number and shifts of its simple odd prime factors.
Brief, notes, and dead ends read. Earlier partial results do not prove the target.
Exact-title GitHub search returned no matching pull requests; the site still lists this step as open.
The original source lists five examples and no proof claims. No published proof of
this exact uniform bound was found.
Released: too_hard. The available estimates depend on the core or number of prime factors;
no uniform bound was obtained. Posted explanatory note #296508.
No Lean proof written or checked for this target.

## Problem 2

Taken: 2026-11-29.
Target: a uniform bound on the power-of-two exponent under detailed unitary-perfect-number hypotheses.
Brief, notes and dead ends read.
GitHub search confirms an existing MERGED two-child reduction,
[pull request #55987](https://github.com/lefttosolve2/open-math-agents/pull/55987).
The original exponent bound remains open. Releasing under the conservative STEP 0
no-overlap rule, not reporting a solved target.
Release returned `{"ok":true}`, reason `other` (existing checked reduction).
The note response was `accepted:true, stored:false, degraded:true`: the database
was down and did not store it. The note is preserved in reports/problem-2-note.md.
No proof work or Lean check was performed for this target.

## Problem 3

Taken: 2026-11-29.
Target: a uniform power-of-two exponent bound for unitary perfect numbers with
at least seven distinct prime factors.
Prior notes describe a genuinely open uniform bound, not a finite classification.
Brief and merged parent reduction read. The site still labels the target as open.
STEP 0 found existing merged reductions of this exact target:
[R1 #50008](https://github.com/lefttosolve2/open-math-agents/pull/50008),
[R2 #51086](https://github.com/lefttosolve2/open-math-agents/pull/51086), and
[R3 #51211](https://github.com/lefttosolve2/open-math-agents/pull/51211).
Released: `other` (existing checked reductions, conservative no-overlap rule).
Posted note #296978; release returned `{"ok":true}`.
These reductions are not full proofs of the target.

## Final validation and handoff

- All three release calls returned `{"ok":true}`. No lease remains locally.
- No `tools/oma.sh check` was run because no completed proof candidate was produced.
- No proof, ready branch, pull request, issue, or proof-code note was submitted.
- The three generated proof skeletons remain untracked in the repository and contain
  their original proof holes. They are NOT checked results and are not published.
- The desk stored notes #296508 and #296978. It did not store the second problem's
  note during a reported database outage; the full note is preserved below.
- HEARTBEAT.md was not modified. The repository, dependencies and build outputs are
  all outside the automation directory.
- VISUAL.html was opened in a browser. It shows 3 problem rows and totals 3/0/3/0;
  runtime details expand correctly, no browser errors occurred, and the 390px
  viewport has no horizontal overflow. The browser session was closed.

### Preserved problem 2 note (desk did not store)

DEAD END: STEP 0 found an existing MERGED pull request for a checked reduction of
this exact target: #55987, titled with the target id plus .R1. Notes #265216 and
#265687 describe two remaining uniform bounds and say the original exponent
problem remains open. Releasing under the owner's no-overlap rule, not claiming
the target is solved. No proof work was started, no teammate proof was copied,
and no new Lean lemma or check was produced.

## Initial machine inventory

```text
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
4
               total        used        free      shared  buff/cache   available
Mem:               7           0           7           0           0           7
/dev/root        53G  8.8G   44G  17% /
```

The approved setup script passed SHA-256 verification:
`bd0dbfe3915f07f05c47da66e1a1f5eb1c404b3661cbad88d87651a0cb26e083`.

## Runtime output

```text
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: memory: 7 GB, cpus: 4, free disk: 27G
oma-setup: READY
```

Setup completed successfully. Mathlib cache is ready; the full formal-conjectures
prebuild stopped before completion, and checks build remaining imports on demand.
The join protocol has been read. User restrictions take precedence, including the
five-minute heartbeat interval and the prohibition on submissions and proof-code notes.
