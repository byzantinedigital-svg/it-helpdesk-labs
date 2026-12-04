# Lab 010 — Software Deployment

**Environment:** Lab scenario

## Scenario

A user needs an approved application installed.

## Troubleshooting approach

Check inventory, approved version, source and installation requirements.

## Diagnostic commands

```powershell
winget --version
winget list
winget search --id Microsoft.PowerToys --exact
winget show --id Microsoft.PowerToys --exact
```

## Implementation procedure

In a test environment, install only with approval using winget install --id Microsoft.PowerToys --exact; verify version and launch.

## Verification criteria

Record prerequisites, result and rollback plan; do not publish license keys.
