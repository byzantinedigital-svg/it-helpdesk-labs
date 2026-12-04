# Lab 011 — Restaurant POS Troubleshooting

**Environment:** Lab scenario

## Scenario

A kitchen printer stops receiving orders during service.

## Troubleshooting approach

Determine whether one terminal, one printer or the entire POS network is affected.

## Diagnostic commands

```powershell
Get-NetIPConfiguration
# Replace with the approved test printer address:
# Test-NetConnection 192.0.2.10 -Port 9100
```

## Implementation procedure

Use a mock printer scenario; verify power, paper, queue, network and vendor configuration. Port 9100 is only relevant if configured.

## Verification criteria

Document fallback order workflow and escalation; never collect payment card data.
