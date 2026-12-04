# Lab 007 — Windows Event Log Analysis

**Environment:** Lab scenario

## Scenario

An application repeatedly crashes.

## Troubleshooting approach

Correlate the reported time with relevant application and system events.

## Diagnostic commands

```powershell
Get-WinEvent -FilterHashtable @{LogName="Application"; Level=2; StartTime=(Get-Date).AddDays(-1)} -MaxEvents 20
Get-WinEvent -FilterHashtable @{LogName="System"; Level=2; StartTime=(Get-Date).AddDays(-1)} -MaxEvents 20
```

## Implementation procedure

Inspect provider, event ID, timestamp and message; no matching events is a possible outcome.

## Verification criteria

Sanitize messages and distinguish correlation from causation.
