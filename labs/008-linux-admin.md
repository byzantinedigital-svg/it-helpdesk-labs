# Lab 008 — Linux System Administration

**Environment:** Lab scenario

## Scenario

A Linux user cannot read a shared test file.

## Troubleshooting approach

Inspect ownership, permissions and process/service status in a Linux VM or WSL.

## Diagnostic commands

```bash
id
ls -l
mkdir -p ~/it-lab
touch ~/it-lab/test.txt
chmod 640 ~/it-lab/test.txt
ls -l ~/it-lab/test.txt
ps aux
df -h
```

## Implementation procedure

Explain owner/group/other permissions; inspect systemctl status only on a systemd-enabled environment.

## Verification criteria

Record actual permissions and explain least privilege.
