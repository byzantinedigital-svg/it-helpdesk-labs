# Lab 002 — PowerShell Diagnostic Toolkit

**Environment:** Lab scenario

## Scenario

A user reports a slow workstation.

## Troubleshooting approach

Collect OS, CPU, memory, disk and service baselines before changing anything.

## Diagnostic commands

```powershell
Get-CimInstance Win32_OperatingSystem
Get-CimInstance Win32_Processor
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
Get-Service Dhcp,Dnscache
```

## Implementation procedure

Run the included script locally; compare disk and memory figures with Task Manager.

## Verification criteria

Record actual results and distinguish a snapshot from sustained utilization.
