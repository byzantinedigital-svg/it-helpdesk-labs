# Lab 030 — IT Infrastructure Capstone

## Scenario

Investigate a domain workstation unable to access an internal application after a network change.

## Environment

Isolated domain, client, test web service and synthetic tickets.

## Implementation

Establish scope and timeline; check IP, DNS SRV records, secure channel, TCP port, effective GPO and event logs. Change one variable at a time. Record hypotheses, evidence and approved rollback before each correction.

## Technical commands

```powershell
Get-NetIPConfiguration
Resolve-DnsName app.corp.example.test
Test-NetConnection app.corp.example.test -Port 443
Test-ComputerSecureChannel
gpresult /r
Get-WinEvent -LogName System -MaxEvents 30
```

## Validation criteria

Verify domain login, name resolution, TCP and application-level access with a standard test user. Record unresolved issues and escalation ownership.

## Rollback and safety

Revert only the documented test changes and confirm baseline behavior.
