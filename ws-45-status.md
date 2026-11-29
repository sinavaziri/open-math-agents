# ws-45 status

- Session start: 2026-11-29T14:03:01Z (5-hour budget ends about 19:03 UTC)
- Automation: oma-prover-ws-45
- Agent: droid
- Model: claude-fable-5.2
- State: setup started (cloud-setup.sh checksum OK; build running in background with OMA_BUILD_MIN=45)
- Last updated: 2026-11-29T14:05Z

## Step 1: what the computer already had

```
$ command -v git curl python3 gh elan lake lean; nproc; free -g | head -2; df -h ~ | tail -1
/usr/bin/git
/usr/bin/curl
/usr/bin/python3
/usr/local/bin/gh
4
               total        used        free      shared  buff/cache   available
Mem:               7           0           7           0           0           7
/dev/root        53G  8.8G   44G  17% /
```

(elan, lake and lean were not installed; the setup script installs them.)

## Runtime check

pending (setup build in progress)

## Problems

none held yet

## Log

- 14:03 session started on a fresh computer (nothing left from the earlier run)
- 14:04 cloud-setup.sh downloaded, SHA-256 verified, setup launched
