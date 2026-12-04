# Lab 012 — Microsoft 365 Support

**Environment:** Lab scenario

## Scenario

A user cannot sign in to Outlook or Teams.

## Troubleshooting approach

Check service health, scope, browser sign-in, account status and MFA prompts.

## Diagnostic commands

```powershell
Test-NetConnection login.microsoftonline.com -Port 443
Resolve-DnsName login.microsoftonline.com
```

## Implementation procedure

Use a test tenant if available; compare web and desktop behavior. Admin actions require authorized access.

## Verification criteria

Record error code and timestamp; never request passwords or MFA codes.
