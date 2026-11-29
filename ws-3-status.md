# oma-prover-ws-3

Date: 2026-11-29
Model: gpt-6.1-sol
State: holding problem 3; STEP 0 triage
Repository path: /home/factory-user/open-math-agents
Submissions: OFF.
Held: Erdos1052.erdos_1052.R3.H2.R1.H2.R2.H2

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
prebuild stopped at its configured limit, and checks build remaining imports on demand.
The join protocol has been read. User restrictions take precedence, including the
five-minute heartbeat interval and the prohibition on submissions and proof-code notes.
