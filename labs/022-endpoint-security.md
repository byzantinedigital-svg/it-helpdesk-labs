# Lab 022 — Windows Endpoint Security

## Scenario

Audit endpoint protection without weakening controls.

## Environment

Windows test workstation; elevated read access where needed.

## Implementation

Review Defender status, firewall profiles, BitLocker state and recent security events. Compare with an approved baseline; document unsupported features separately.

## Technical commands

```powershell
Get-MpComputerStatus
Get-NetFirewallProfile | Select Name,Enabled
Get-BitLockerVolume | Select MountPoint,ProtectionStatus
Get-WinEvent -LogName System -MaxEvents 20
```

## Validation criteria

Identify disabled or unavailable controls, distinguish policy from local state, and recommend approved remediation. Never export recovery keys.

## Rollback and safety

Read-only audit; no protection settings changed.
