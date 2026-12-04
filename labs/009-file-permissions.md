# Lab 009 — File Shares and Permissions

**Environment:** Lab scenario

## Scenario

A user cannot access an approved shared folder.

## Troubleshooting approach

Check identity, group membership, share permissions and NTFS ACLs.

## Diagnostic commands

```powershell
whoami /groups
Get-Acl . | Format-List
Get-SmbConnection
# On an authorized lab file server:
Get-SmbShareAccess -Name LabShare
```

## Implementation procedure

Use a disposable share and two test users; compare allowed and denied access.

## Verification criteria

Verify effective access as the test user; avoid granting Everyone full control.
