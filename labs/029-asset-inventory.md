# Lab 029 — IT Asset Inventory Automation

## Scenario

Collect local hardware and OS inventory in a structured CSV.

## Environment

Windows PowerShell and local CIM access.

## Implementation

Run inventory script, inspect data types and compare RAM, OS and CPU with system settings. Export only sanitized sample data publicly.

## Technical commands

```powershell
.\scripts\Get-LabInventory.ps1 -OutputPath "$env:TEMP\inventory.csv"
Import-Csv "$env:TEMP\inventory.csv"
```

## Validation criteria

Verify CSV headers, nonempty OS and CPU fields, and RAM units. Compare with Task Manager and Settings.

## Rollback and safety

Read-only collection; remove local output if no longer needed.
