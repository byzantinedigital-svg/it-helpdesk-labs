# Lab 026 — Linux Server Administration

## Scenario

Diagnose an unavailable SSH service on a Linux VM.

## Environment

Ubuntu test VM, console access and authorized local client.

## Implementation

Check service state, journal, listening sockets and configuration syntax. If SSH is installed and configuration is valid, restart only the test service from the console.

## Technical commands

```bash
systemctl status ssh
sudo journalctl -u ssh --since today
sudo ss -lntp
sudo sshd -t
# After approved correction:
sudo systemctl restart ssh
```

## Validation criteria

Verify listening port, authorized client login and journal entries; distinguish authentication failures from transport failures.

## Rollback and safety

Keep console access; restore backed-up configuration if restart fails.
