# ws-16 status

- Session start: 2026-11-29 (scheduled automation run, display name oma-prover-ws-16)
- Agent: droid, model GLM-5.3
- Status: setup started

## Step 1 environment inventory

```
command -v git curl python3 gh elan lake lean
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
(elan, lake, lean not yet present)

nproc: 4
free -g: total 7, used 0, free 7
df -h ~: 53G total, 8.7G used, 44G free (17%)
```

## Progress

- cloud-setup.sh downloaded, checksum verified (bd0dbfe...083 OK).
- Long build (OMA_BUILD_MIN=45) started in background; will update after runtime check.
