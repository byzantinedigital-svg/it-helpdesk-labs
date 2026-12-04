# Lab 021 — Wireshark Packet Analysis

## Scenario

Differentiate DNS failure from TCP connection failure.

## Environment

Wireshark on an authorized lab adapter; no third-party traffic capture.

## Implementation

Start capture, resolve example.com and make an HTTPS request. Compare DNS query/response, TCP SYN/SYN-ACK/ACK and TLS negotiation. Cached DNS or HTTP/3 may change observed traffic; use a fresh lookup and TCP test.

## Technical commands

```text
dns
tcp.flags.syn == 1
tcp.analysis.retransmission
tcp.port == 443
```

## Validation criteria

Identify a matching DNS transaction and TCP flow by endpoints and stream. Explain why a retransmission alone does not prove packet loss.

## Rollback and safety

Stop capture; publish only sanitized screenshots or synthetic traces.
