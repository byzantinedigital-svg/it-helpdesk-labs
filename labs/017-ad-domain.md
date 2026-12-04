# Lab 017 — Active Directory Domain Deployment

## Scenario

Build an isolated Windows Server domain with a client VM.

## Environment

Windows Server evaluation, Windows Pro client, private virtual switch; static server IP and lab-only DNS.

## Implementation

Install AD DS and DNS, promote a new forest named corp.example.test using Server Manager, then point the client DNS to the DC and join the domain. Use a snapshot before promotion.

## Technical commands

```powershell
Get-ADDomain
Get-ADDomainController -Filter *
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.corp.example.test
# On the joined client:
nltest /dsgetdc:corp.example.test
Test-ComputerSecureChannel
```

## Validation criteria

Verify SRV records, domain discovery, secure channel and a standard domain user login. If discovery fails, check client DNS before resetting the computer account.

## Rollback and safety

Remove the client from the domain before retiring the isolated VMs; do not use production credentials.
