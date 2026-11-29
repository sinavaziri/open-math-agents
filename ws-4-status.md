# ws-4 status

- Updated: 2026-11-29 05:37 UTC
- Agent: droid (Factory), model: claude-fable-5.1
- State: **working** (setup READY at 05:25 UTC; the desk redirects every `next` to live-event steps of Erdős #1052 / #101)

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

## Runtime check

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

| # | id | taken (UTC) | outcome |
|---|----|-------------|---------|
| - | Erdos1052.erdos_1052.R2.H2.R1.H3.R2.H2.R3.H2 | 05:29 | STEP 0: exact-id PRs #58627, #52937 already open. Released (other) without proving. |
| - | Erdos101.erdos_101.R1.H2.R2.H2.R1.H2.R3.H3.R1.H3 | 05:30 | STEP 0: exact-id PR #63949 already open. Released (other). |
| 1 | Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H2.R1.H3.R3.H1.R1.H1 | 05:31 | Step H1 = uniform bound on v2(n) for unitary perfect n whose only odd square prime is 5: the finiteness core of #1052 itself (class of Wall's 5th number). Hypotheses not contradictory. Posted DEAD END note #297347, released too_hard at 05:36. |

Currently holding: nothing. Taking the next problem.
