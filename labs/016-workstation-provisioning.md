# Lab 016 — Workstation Provisioning

**Environment:** Lab scenario

## Scenario

A new employee needs a ready-to-use workstation.

## Troubleshooting approach

Inventory hardware, apply approved updates, verify encryption and endpoint protection, configure approved access.

## Diagnostic commands

```powershell
Get-CimInstance Win32_ComputerSystem
Get-CimInstance Win32_OperatingSystem
Get-BitLockerVolume
Get-MpComputerStatus
```

## Implementation procedure

Use a disposable Windows VM; some commands require elevation or supported editions.

## Verification criteria

Record onboarding checklist, exceptions and user acceptance; do not publish recovery keys.
