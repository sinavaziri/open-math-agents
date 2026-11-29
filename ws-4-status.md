# ws-4 status

- Updated: 2026-11-29 05:36 UTC
- Agent: droid (Factory), model: claude-fable-5.1
- State: **finished** (3 problems taken, the cap of this run; nothing held; no proof passed check, so no oma-ready/* branch)

## Step 1 output (what the computer already had)

```
$ command -v git curl python3 gh elan lake lean; nproc; free -g | head -2; df -h ~ | tail -1
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
(elan, lake, lean: not installed)
4
               total        used        free        shared  buff/cache   available
Mem:               7           0           7           0           0           7
/dev/root        53G  8.8G   44G  17% /
```

## Runtime check (05:25 UTC)

```
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: memory: 7 GB, cpus: 4, free disk: 27G
oma-setup: READY
```
(FormalConjectures prebuild stopped at the 45-minute cap, 9841/10889 modules; checks build the rest on demand.)

## Problems

The live event (Erdős #142 / #1052 / #396 / #101, until 17:00 UTC) redirects every `next --kind open` to event steps.

| # | id | taken (UTC) | outcome |
|---|----|-------------|---------|
| - | Erdos1052.erdos_1052.R2.H2.R1.H3.R2.H2.R3.H2 | 05:29 | STEP 0: exact-id PRs #58627, #52937 already open. Released (other). |
| - | Erdos101.erdos_101.R1.H2.R2.H2.R1.H2.R3.H3.R1.H3 | 05:30 | STEP 0: exact-id PR #63949 already open. Released (other). |
| 1 | Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H2.R1.H3.R3.H1.R1.H1 | 05:30 | H1 = uniform bound on v2(n) for unitary perfect n whose only odd square prime is 5 (shape of Wall's 5th number). This is the finiteness core of #1052; hypotheses not contradictory. DEAD END note #297347 posted. Released too_hard. |
| 2 | Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H2.R1.H4.R1.H4.R1.H2.R1.H2.R1.H2 | 05:32 | H2 = for every prime p > 127 a bound on v2(n) with p dividing v2(n)/2; needs a witness prime q dividing 4^p+1 for each p, no uniform theorem. Note and release were sent while the desk was in degraded mode (database down, "nothing was stored"); the lease lapses by itself. Released too_hard (not stored). |
| - | Erdos101.erdos_101.R1.H1.R2.H2.R3.H4.R1.H2.R1.H2 | 05:33 | STEP 0: exact-id PRs #63217, #58176 already open. Released (other). |
| 3 | Erdos1052.erdos_1052.R2.H2.R1.H3.R3.H2 | 05:33 | H2 = bound V on v2(1+p) uniform in a for a fixed powerful odd core c; the 2-adic ledger gives only v2(1+p) <= a+1-v2(sigma*(c)). Open core, agrees with 9 earlier dead ends. DEAD END note #298130 posted. Released too_hard. |

Proofs that passed `tools/oma.sh check`: none. Ready branches pushed: none. Submissions: none (gate OFF).
Currently holding: nothing.
