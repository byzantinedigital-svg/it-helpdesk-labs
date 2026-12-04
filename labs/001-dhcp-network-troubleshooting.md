\# Lab 001 — DHCP and Network Connectivity Troubleshooting



\## Incident Overview



\- Date: December 4, 2026

\- Ticket ID: HD-001

\- Environment: Windows Workstation

\- Classification: Simulated Help Desk Incident

\- Priority: P3 — Single Workstation Affected

\- Status: Resolved



\## Executive Summary



Following a structured investigative troubleshooting methodology,

I investigated a workstation experiencing network connectivity

failure. I evaluated physical connectivity, analyzed IPv4

configuration, identified a stopped DHCP Client service, restored

service operation, obtained a valid DHCP lease, and verified

network functionality.



\## 1. Initial Findings



The employee reported that their workstation was connected to

the network but unable to access websites.



\### Diagnostic Commands



```powershell

ipconfig /all

Get-NetIPConfiguration

```



\### Initial Results



| Configuration | Result |

| --- | --- |

| IPv4 Address | 169.254.32.17 |

| Subnet Mask | 255.255.0.0 |

| Default Gateway | Missing |

| DHCP Enabled | Yes |

| DNS Server | Missing |



The APIPA address indicated that the workstation had failed

to obtain a valid DHCP lease.



Other employees were accessing network resources normally,

suggesting a localized connectivity issue.



An initial DHCP renewal attempt returned a timeout error.



\## 2. Physical Connectivity Investigation



\- Confirmed the Ethernet cable was securely connected.

\- Verified the network adapter link light was illuminated.

\- Confirmed the switch port was active.

\- Verified other workstations on the switch operated normally.

\- Tested a known working Ethernet cable without improvement.



These findings reduced the likelihood of physical connectivity

faults and supported further investigation of workstation

services and network configuration.



\## 3. DHCP Client Service Investigation



```powershell

Get-Service -Name Dhcp | Select-Object Name, Status, StartType

```



The DHCP Client service was found to be stopped.



\### Root Cause



The stopped DHCP Client service prevented the workstation

from obtaining a valid DHCP lease.



The underlying reason the service stopped was not established.



\## 4. Corrective Action



The following commands were selected to restore service

operation and obtain a valid DHCP lease:



```powershell

Start-Service -Name Dhcp

ipconfig /renew

ipconfig /all

```



\### Restored Network Configuration



| Configuration | Result |

| --- | --- |

| IPv4 Address | 192.168.10.47 |

| Subnet Mask | 255.255.255.0 |

| Default Gateway | 192.168.10.1 |

| DHCP Server | 192.168.10.5 |

| DNS Server | 192.168.10.10 |



\## 5. Resolution Verification



\### DHCP Client Service



```powershell

Get-Service -Name Dhcp | Select-Object Name, Status, StartType

```



Result: Running, with Automatic startup configured.



\### Local Gateway Connectivity



```powershell

$gw = (Get-NetIPConfiguration | Where-Object {

&#x20;   $\_.IPv4DefaultGateway -ne $null

}).IPv4DefaultGateway.NextHop



Test-NetConnection -ComputerName $gw -InformationLevel Detailed

```



Result: Successful ICMP response from the default gateway.



Note: Systems with multiple active gateways may require

additional interface filtering.



\### External IP Connectivity



```powershell

Test-NetConnection -ComputerName 8.8.8.8 -InformationLevel Detailed

```



Result: Successful ICMP response from an external IP address.



\### DNS Name Resolution



```powershell

Resolve-DnsName -Name example.com -Type A

```



Result: Successful IPv4 name resolution.



\### HTTPS Port Connectivity



```powershell

Test-NetConnection -ComputerName example.com -Port 443

```



Result: TcpTestSucceeded returned True.



\### End-User Verification



The employee confirmed that websites were loading normally.



\## 6. Preventive Recommendations



\- Verify DHCP Client service startup configuration.

\- Review Windows System and Service Control Manager logs.

\- Monitor for recurring DHCP lease failures.

\- Document and escalate recurring service interruptions.



\## 7. Lessons Learned



\- A 169.254.x.x address is an important indicator of

&#x20; DHCP address assignment failure.

\- Establish the scope of an incident before making changes.

\- Use the least disruptive corrective action necessary.

\- Verify functionality before closing a support ticket.

\- Distinguish an identified fault from its underlying cause.

\- Successful TCP port connectivity alone does not prove

&#x20; application-level functionality.



\## 8. Technical Skills Demonstrated



\- Windows troubleshooting

\- PowerShell

\- TCP/IP networking

\- DHCP and APIPA analysis

\- DNS diagnostics

\- Windows service administration

\- Network connectivity verification

\- Root cause analysis

\- Professional incident documentation



\## Lab Transparency



This project was completed as an AI-assisted help desk

simulation. Troubleshooting decisions, command selection,

and initial report writing were performed by the learner,

with AI-assisted instruction, technical feedback, simulated

diagnostic results, and documentation refinement.



The incident and its resolution results are simulated and

do not represent a production environment.

