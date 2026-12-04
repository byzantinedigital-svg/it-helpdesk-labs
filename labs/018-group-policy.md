# Lab 018 — Group Policy Administration

## Scenario

Apply a workstation policy to a test OU without affecting other users.

## Environment

Domain from Lab 017; test workstation and test user in dedicated OUs.

## Implementation

Create a GPO in GPMC, configure a screen-lock policy under Computer Configuration, link only to the test workstation OU, and check security filtering.

## Technical commands

```powershell
Get-GPO -All
# On the test client:
gpupdate /force
gpresult /scope computer /r
gpresult /h "$env:TEMP\gpo-report.html"
```

## Validation criteria

Compare applied and denied GPOs, verify the actual lock behavior and confirm an out-of-scope client is unaffected.

## Rollback and safety

Unlink the test GPO and refresh policy; verify effective settings after rollback.
