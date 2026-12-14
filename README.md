# Multi-Tenant VXLAN Overlay with NFV Service Chaining

## Project Overview
This project demonstrates a Linux-based VXLAN overlay network simulation and Network Function Virtualization (NFV) firewall service chaining.

## Technologies Used
- Ubuntu on WSL2
- Open vSwitch
- Linux Network Namespaces
- VXLAN
- Linux Bridges
- iptables Firewall
- Virtual Ethernet (veth) Interfaces

## VXLAN Configuration
- VXLAN ID: 100
- VTEP-A IP: 192.168.100.1
- VTEP-B IP: 192.168.100.2
- Host A IP: 10.10.10.1
- Host B IP: 10.10.10.2

## VXLAN Connectivity Test
Host A successfully communicated with Host B.

- Packets transmitted: 4
- Packets received: 4
- Packet loss: 0%

## NFV Firewall Service Chaining
A firewall namespace was configured between two network segments.

- Tenant A: 10.10.1.1
- Tenant A2: 10.30.1.2
- Firewall interface A: 10.10.1.254
- Firewall interface B: 10.30.1.254

## Firewall Testing
1. ICMP traffic was allowed using iptables.
2. Tenant A successfully pinged Tenant A2.
3. ICMP traffic was then blocked using a DROP rule.
4. The second ping test showed 100% packet loss.
5. Firewall counters verified both ACCEPT and DROP rules.

## Implementation Note
The VXLAN tunnel was demonstrated using Linux VXLAN interfaces and Linux bridges in separate network namespaces. The NFV firewall demonstration used Open vSwitch bridges and a dedicated firewall namespace. This is a single-machine WSL2 simulation.

## Conclusion
The project demonstrates VXLAN overlay connectivity and NFV firewall-based traffic filtering in a virtual network environment.
