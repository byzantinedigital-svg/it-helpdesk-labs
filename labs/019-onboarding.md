# Lab 019 — Automated Employee Onboarding

## Scenario

Provision disabled test accounts from a CSV with duplicate detection.

## Environment

AD PowerShell module, delegated test OU, synthetic identities only.

## Implementation

Use the onboarding script with -WhatIf first. Review names and OU, then execute against the test OU. Accounts remain disabled until an approved password and activation process.

## Technical commands

```powershell
Import-Csv .\samples\onboarding.csv
.\scripts\New-LabUsers.ps1 -CsvPath .\samples\onboarding.csv -TargetOU "OU=LabUsers,DC=corp,DC=example,DC=test" -WhatIf
```

## Validation criteria

Verify dry-run makes no changes; after authorized execution check account count, OU, disabled state and duplicate handling on rerun.

## Rollback and safety

Remove only the synthetic accounts created for this exercise after review.
