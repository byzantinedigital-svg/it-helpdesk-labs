# Lab 013 — Cybersecurity Incident Investigation

**Environment:** Lab scenario

## Scenario

A user reports a suspicious email and unexpected sign-in.

## Troubleshooting approach

Preserve evidence, inspect sender and headers, establish scope and escalate.

## Diagnostic commands

```powershell
# Read-only local log review, if authorized:
Get-WinEvent -FilterHashtable @{LogName="Security"; Id=4624,4625; StartTime=(Get-Date).AddHours(-24)} -MaxEvents 30
```

## Implementation procedure

Use synthetic email headers and login records; compare failed and successful sign-ins.

## Verification criteria

Document evidence, uncertainty, containment recommendations and escalation; do not open suspicious links.
