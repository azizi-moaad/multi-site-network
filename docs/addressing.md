# Addressing plan

| VLAN / link | Network | Gateway |
| --- | --- | --- |
| HQ 10 USERS | 10.1.10.0/24 | 10.1.10.1 |
| HQ 20 SERVERS | 10.1.20.0/24 | 10.1.20.1 |
| HQ 30 IT | 10.1.30.0/24 | 10.1.30.1 |
| HQ 99 MGMT | 10.1.99.0/24 | 10.1.99.1 |
| R-HQ to CORE-HQ | 10.1.0.0/30 | R-HQ .1, CORE-HQ .2 |
| Branch 10 USERS | 10.2.10.0/24 | 10.2.10.1 |
| Branch 99 MGMT | 10.2.99.0/24 | 10.2.99.1 |
| HQ WAN | 203.0.113.0/30 | ISP .1, R-HQ .2 |
| Branch WAN | 198.51.100.0/30 | ISP .1, R-BR .2 |
| Internet LAN | 192.0.2.0/24 | 192.0.2.1 |

VLAN 999 is the unused native VLAN.
