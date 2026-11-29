# ws-6 status

Session start: 2026-11-29 13:34 UTC
Agent: droid, model: claude-opus-5-5
State: READY; event (Erdos #142, until 17:00 UTC) redirects next to deep reduction steps. Triaging steps one at a time (14:11 UTC).

## Step 1 output
```
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
4 CPUs, 7 GB RAM, 44 GB free disk
```
(elan, lake, lean installed by setup)

cloud-setup.sh checksum: OK

## Runtime check (14:00 UTC)
```
oma-setup: gh: logged in as sinavaziri
oma-setup: lean: Lean (version 4.33.1)
oma-setup: formal-conjectures: at 9097e2f90e66
oma-setup: desk: reachable
oma-setup: READY
```
formal-conjectures prebuild: ~9826/10889 modules at 14:08 UTC (running, OMA_BUILD_MIN=45 cap).

## Problems taken and released (all with triage notes posted, STEP 0 done each time)
1. Erdos142...lower.R2.H1.R1.H2.R2.H1.R3.H1.R3.H2 - released other (has R1,R2 on main; open r3-vs-r4 core)
2. Erdos1052.erdos_1052.R2.H2.R3.H1 - released other (max reductions; Mersenne-count core)
3. Erdos1052...R1.H2.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H3 - released other (R1,R2 on main; uniform v2 core)
4. Erdos1052...R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R2.H2.R4.H3 - released too_hard (3^11 core, minFac bound)
5. Erdos1052...R1.H2.R2.H2.R2.H4.R1.H2 - released too_hard (uniform v2 bound, open core)
6. Erdos1052...R1.H2.R1.H1.R1.H3.R1.H2.R3.H3.R2.H2 - released too_hard (S={5,r} branch)
7. Erdos396.erdos_396.R2.H2.R1.H2.R2.H3.R3.H3 - released too_hard (sqrt-smooth window core)
8. Erdos1052...R1.H2.R1.H1.R1.H2.R1.H4.R3.H2.R1.H1 - released too_hard (single repeated z < 2100)
9. Erdos1052...R1.H2.R1.H1.R1.H3.R1.H4.R1.H1.R1.H1.R1.H2.R1.H1 - released too_hard (9161 | v5 branch)
10. Erdos1052...R1.H2.R1.H1.R1.H1.R2.H2 - released other (R1,R2,R3 merged; Subbarao finiteness core)
11. Erdos1052...R1.H2.R1.H1.R1.H2.R1.H4.R1.H4.R1.H2.R1.H2.R2.H1.R1.H3.R2.H2 - released other (R1 merged, R1.H1 proved; near-perfect chains remain)
12. Erdos1052...R1.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R3.H2.R1.H1.R2.H2 - released too_hard (window prime q=2z-1, a=16 mod 32)
13. Erdos1052...R1.H2.R1.H1.R1.H2.R1.H4.R1.H4.R1.H2.R1.H2.R3.H3.R2.H1 - released other (R1 #60350 merged; k=20,21,25 children)
14. Erdos1052...R1.H2.R1.H1.R1.H2.R1.H4.R2.H3.R2.H1 - released other (R1,R2 merged; open count bounds)
15. Erdos142...lower.R2.H1.R1.H2.R2.H1.R3.H1.R2.H2 - released too_hard (dense common-shift core; SA barrier)
16. Erdos1052...R1.H2.R1.H2.R1.H1.R1.H1.R1.H3.R1.H2 - released other (R1 merged; thick-kernel family)
17. Erdos396.erdos_396.R1.H2.R3.H2.R1.H2.R2.H3 - released too_hard (open existence claim of Erdos 396)
18. Erdos1052...R1.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R3.H2.R1.H1.R2.H1 - released too_hard (window prime, 64 | a)
19. Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R2.H3.R2.H4 - released too_hard (large-prime carry core of #396)
20. Erdos1052.erdos_1052.R2.H2.R1.H3.R1.H2.R1.H2 - released too_hard (fixed-kernel exponent finiteness)
21. Erdos101.erdos_101.R1.H2.R3.H2.R3.H4.R1.H2 - released missing_lemma (Elekes-Szabo four-rich-line core)
22. Erdos1052...R1.H2.R1.H2.R1.H1.R1.H1.R1.H3.R1.H3.R3.H2.R1.H2 - released too_hard (a = 2^15 m, F15 branch)
23. Erdos101.erdos_101.R1.H1.R3.H2.R2.H4.R2.H2.R1.H2 - released too_hard (#101-hard inverse theorem)
24. Erdos1052...R1.H2.R1.H1.R1.H2.R1.H4.R1.H4.R1.H2.R1.H3.R1.H1.R1.H2.R1.H1.R1.H1 - released too_hard (257^2 | n branch)

No proofs passed check yet; every step handed out is a deep open reduction leaf (Subbarao/Erdos-396/Erdos-101/Erdos-142 cores).
