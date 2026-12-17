**English** | [Українська](README.uk.md)

# Corporate Network Step 01: Core Segmentation & Inter-VLAN Routing

![Cisco Packet Tracer](https://img.shields.io/badge/Simulator-Cisco%20Packet%20Tracer-1BA0D7?style=flat-square&logo=cisco)
![Status](https://img.shields.io/badge/Stage-01%20Completed-success?style=flat-square)

## Series Navigation & Prerequisites
* **Previous Step:** None (Initial stage of the project)
* **Current Step:** `corp-net-01-core-segmentation` (Core L2/L3 Segmentation & DHCP)
* **Next Step:** `corp-net-02-ssh-l2-l3-hardening` *(Coming soon)*

---

## Project Overview
This repository represents the first stage of an iterative enterprise network build in Cisco Packet Tracer. The goal of this stage is to logically segment a corporate LAN using VLANs, isolate unused switch ports, configure Router-on-a-Stick for inter-VLAN routing, and automate IP address assignment via DHCP.

## Network Topology
![Network Topology](topology/network-topology.png)

## IP Addressing & VLAN Plan

| VLAN ID | Segment Name | Subnet (CIDR) | Default Gateway | Assigned Devices / Ports |
| :--- | :--- | :--- | :--- | :--- |
| **10** | `Admins` | `10.10.10.0/24` | `10.10.10.1` | `Admin-PC1` (`Fa0/1`), `Admin-PC2` (`Fa0/2`) — DHCP |
| **20** | `Users` | `10.10.20.0/24` | `10.10.20.1` | `User-PC1` (`Fa0/3`), `User-PC2` (`Fa0/4`) — DHCP |
| **30** | `Servers` | `10.10.30.0/24` | `10.10.30.1` | `Web-DNS-Server` (`10.10.30.10`), `Syslog-NTP-Server` (`10.10.30.11`) |
| **99** | `Management` | `10.10.99.0/24` | `10.10.99.1` | `SW1` SVI (`10.10.99.2/24`) |
| **999** | `Blackhole` | No IP | None | Unused ports (`Fa0/7–24`, `G0/2`) — `shutdown` |

---

## Implemented Configurations & Baseline Controls

| Control / Feature | Device | Description & Purpose |
| :--- | :--- | :--- |
| **Device Hardening (Base)** | `R1`, `SW1` | Configured `hostname`, `banner motd`, `service password-encryption`, `enable secret`, and console password with `logging synchronous`. |
| **VLAN Segmentation** | `SW1` | Separated traffic into Admins, Users, Servers, Management, and Blackhole VLANs. |
| **Unused Port Isolation** | `SW1` | Moved all unused interfaces (`Fa0/7–24`, `G0/2`) into VLAN `999` and disabled them (`shutdown`) to prevent unauthorized physical access. |
| **802.1Q Trunking** | `SW1` ↔ `R1` | Configured `G0/1` as an explicit trunk allowing only operational VLANs (`10,20,30,99`). |
| **Router-on-a-Stick & DHCP** | `R1` | Created `.10`, `.20`, `.30`, `.99` sub-interfaces with `dot1Q` encapsulation and DHCP pools excluding the first 10 static addresses (`.1–.10`). |

*Full running configurations are available in the [`configs/`](configs/) directory (`router-r1.cfg` and `switch-sw1.cfg`).*

---

## Verification Evidence

### 1. VLAN Allocation & Switch Ports (`show vlan brief`)
![VLAN Brief](screenshots/show-vlan-brief.png)

### 2. Router Sub-Interfaces (`show ip interface brief`)
![IP Interface Brief](screenshots/show-ip-int-brief.png)

### 3. Inter-VLAN Connectivity (`ping` test)
![Ping Verification](screenshots/ping-verification.png)

---

## Repository Structure
```text
├── README.md                 # Project report (English)
├── README.uk.md              # Project report (Ukrainian)
├── topology/
│   ├── topology.pkt   # Cisco Packet Tracer project file
│   └── network-topology.png  # Exported topology diagram
├── configs/
│   ├── router-r1.cfg         # R1 running configuration
│   └── switch-sw1.cfg        # SW1 running configuration
└── screenshots/              # Verification screenshots