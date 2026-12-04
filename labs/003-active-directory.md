# Lab 003 — Active Directory Administration

**Environment:** Lab scenario

## Scenario

A new employee needs access and an existing employee is locked out.

## Troubleshooting approach

Verify identity and approved access; inspect account state in a disposable domain lab.

## Diagnostic commands

```powershell
Get-ADUser -Identity labuser -Properties LockedOut,Enabled
Get-ADGroupMember -Identity LabSupport
# After authorization in the lab only:
Unlock-ADAccount -Identity labuser
```

## Implementation procedure

Requires a test domain and RSAT ActiveDirectory module. Create a test account and group using AD Users and Computers; verify membership and unlock behavior.

## Verification criteria

Record account state before and after; never reset a real account without authorization.
