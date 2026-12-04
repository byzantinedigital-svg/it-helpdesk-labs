# Lab 028 — Microsoft Entra ID Administration

## Scenario

Design least-privilege cloud identity onboarding and MFA verification.

## Environment

Authorized test tenant; licensing and admin permissions vary.

## Implementation

Create synthetic user and group in Entra admin center, assign only a required test role if authorized, review authentication methods and sign-in logs. Use report-only Conditional Access if licensed; exclude emergency access accounts from test policy.

## Technical commands

```text
Entra admin center > Users
Entra admin center > Groups
Entra admin center > Monitoring & health > Sign-in logs
Protection > Conditional Access (if licensed)
```

## Validation criteria

Verify group membership, expected access and sign-in policy outcome. Document unavailable licensing features rather than assuming success.

## Rollback and safety

Remove test assignments and users; never enforce tenant-wide policies in this exercise.
