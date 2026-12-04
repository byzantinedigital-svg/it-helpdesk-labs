# Lab 024 — Backup and Disaster Recovery

## Scenario

Restore a deleted synthetic file and verify integrity.

## Environment

Separate source, backup and restore directories on test storage.

## Implementation

Create a sample file, copy it to backup storage, record SHA256, simulate deletion of the source copy only, restore to a separate folder and compare hashes. Measure recovery time and discuss recovery point objectives.

## Technical commands

```powershell
Get-FileHash .\source\sample.txt -Algorithm SHA256
Copy-Item .\source\sample.txt .\backup\sample.txt
Copy-Item .\backup\sample.txt .\restore\sample.txt
Get-FileHash .\restore\sample.txt -Algorithm SHA256
```

## Validation criteria

Compare source and restored hashes and verify file opens. Document elapsed recovery time and backup age; a successful copy is not proof of recoverability.

## Rollback and safety

Keep backup intact; clean up only disposable lab files.
