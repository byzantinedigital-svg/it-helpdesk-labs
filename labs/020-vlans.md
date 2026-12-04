# Lab 020 — VLANs and Network Segmentation

## Scenario

Separate staff and guest traffic using a simulated managed network.

## Environment

Packet Tracer or equivalent; two switches, router and four simulated clients.

## Implementation

Assign staff VLAN 10 (192.168.10.0/24) and guest VLAN 20 (192.168.20.0/24). Configure access ports, an 802.1Q trunk and router interfaces with .1 gateways. Apply an ACL denying guest access to staff while permitting intended upstream traffic.

## Technical commands

```text
show vlan brief
show interfaces trunk
show ip interface brief
show access-lists
```

## Validation criteria

Test same-VLAN reachability, gateway reachability, denied guest-to-staff traffic and permitted upstream traffic. Check ACL direction and order if results differ.

## Rollback and safety

Save a separate simulation file before changes; revert ACL and port assignments if needed.
