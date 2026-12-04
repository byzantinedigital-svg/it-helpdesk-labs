# Lab 006 — Network Connectivity Diagnostics

**Environment:** Lab scenario

## Scenario

A user cannot reach a web application.

## Troubleshooting approach

Separate local link, addressing, routing, DNS and application connectivity.

## Diagnostic commands

```powershell
Get-NetAdapter
Get-NetIPConfiguration
route print
Test-NetConnection example.com -Port 443
tracert -d 1.1.1.1
```

## Implementation procedure

Compare DNS and TCP results; note that ICMP may be blocked.

## Verification criteria

Record which layer fails and verify the actual application.
