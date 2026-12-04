# Lab 015 — Remote Desktop Support

**Environment:** Lab scenario

## Scenario

A remote user needs assistance with an application.

## Troubleshooting approach

Verify identity, obtain consent, check approved remote support tooling and connectivity.

## Diagnostic commands

```powershell
# Replace with an authorized lab host:
# Test-NetConnection labhost -Port 3389
# Test-NetConnection labhost -Port 22
```

## Implementation procedure

Use two owned lab systems or VMs; test RDP or SSH only if enabled and authorized.

## Verification criteria

Document connection and consent; do not expose RDP directly to the internet.
