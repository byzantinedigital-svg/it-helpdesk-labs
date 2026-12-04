# Lab 005 — Windows Performance Troubleshooting

**Environment:** Lab scenario

## Scenario

A workstation becomes sluggish during normal work.

## Troubleshooting approach

Check resource utilization over time, free space and recent changes.

## Diagnostic commands

```powershell
Get-CimInstance Win32_OperatingSystem
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10 Name,CPU
Get-Counter "\Processor(_Total)\% Processor Time" -SampleInterval 2 -MaxSamples 5
```

## Implementation procedure

Compare samples with Task Manager; CPU in Get-Process is cumulative seconds, not instantaneous percent.

## Verification criteria

Identify a supported hypothesis; do not terminate processes without approval.
