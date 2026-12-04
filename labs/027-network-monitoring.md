# Lab 027 — Automated Network Monitoring

## Scenario

Record timestamped TCP reachability checks for approved endpoints.

## Environment

PowerShell on Windows; explicit list of authorized hosts.

## Implementation

Run the monitoring script against a lab web service and a known closed port. Compare records and investigate DNS or firewall issues separately.

## Technical commands

```powershell
.\scripts\Test-LabEndpoint.ps1 -ComputerName localhost -Port 443 -OutputPath "$env:TEMP\endpoint-check.csv"
```

## Validation criteria

Verify CSV timestamps and true/false results against known service state. TCP success is not application health.

## Rollback and safety

Read-only network checks; keep output outside public repository.
