# Lab 025 — Splunk SIEM Investigation

## Scenario

Triage repeated authentication failures followed by a successful login.

## Environment

Splunk test instance with synthetic Windows events; field names may vary.

## Implementation

Establish a time window, aggregate failures by source and account, then correlate successful logins and privileged events. Consider service accounts, scheduled tasks and legitimate administration before escalation.

## Technical commands

```spl
index=windows EventCode=4625 | stats count dc(user) AS users by src_ip

index=windows (EventCode=4624 OR EventCode=4625 OR EventCode=4672) | table _time host user src_ip EventCode | sort 0 _time
```

## Validation criteria

Confirm field extraction, distinguish password spraying from repeated failures against one account, and document evidence, uncertainty and escalation criteria.

## Rollback and safety

Use synthetic logs only; no account lockouts or containment on real systems.
