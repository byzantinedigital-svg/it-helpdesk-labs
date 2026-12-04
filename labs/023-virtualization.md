# Lab 023 — Virtualization and Home Lab Deployment

## Scenario

Create isolated client/server VMs for repeatable testing.

## Environment

Hyper-V capable Windows edition or equivalent hypervisor; adequate RAM and disk.

## Implementation

Check virtualization support, create a private switch, build two VMs from licensed evaluation media, configure isolated addressing, and take a checkpoint before changes.

## Technical commands

```powershell
Get-VM | Select Name,State,MemoryAssigned
Get-VMSwitch | Select Name,SwitchType
Get-VMNetworkAdapter -VMName LabClient
```

## Validation criteria

Verify both VMs boot and communicate on the private network, and that the private switch does not expose them to the physical LAN. Test checkpoint recovery on disposable data.

## Rollback and safety

Remove checkpoints and VMs only after preserving needed evidence; checkpoints are not backups.
