# Troubleshooting report

Faults met while building the lab.

## 1. IT-PC received no DHCP address
- **Symptom / scope:** IT-PC only; PC1 received an address.
- **Checks:** `show vlan brief` on SW-HQ showed Fa0/3 in VLAN 1.
- **Root cause:** IT-PC's access port was not assigned to VLAN 30.
- **Fix:** `switchport access vlan 30` on Fa0/3.
- **Verification:** Fa0/3 listed under VLAN 30 and IT-PC reached 10.1.30.1.
- **Follow-up:** the server still did not answer. After checking the server settings and DHCP pools, addressing worked.
- **Prevention:** run `show vlan brief` after configuring access ports.

![Before](screenshots/faults/vlan-before.png)
![After](screenshots/faults/vlan-after.png)

## 2. R-HQ had no routes to the HQ VLANs
- **Symptom / scope:** VPN tests from the branch failed.
- **Checks:** `show ip route` on R-HQ had no OSPF (`O`) routes.
- **Likely cause:** OSPF adjacency with CORE-HQ had not completed. The exact reason was not confirmed.
- **Fix:** re-entered the OSPF configuration on R-HQ.
- **Verification:** neighbor reached FULL and the four HQ VLAN routes appeared.
- **Prevention:** check neighbors and routes before building on top of them.

## 3. VPN tunnel never came up
- **Symptom / scope:** PC3 could not reach 10.1.20.10. The routers could ping each other.
- **Checks:** no ISAKMP security association, 0 packets encrypted, VPN ACL matching traffic.
- **Root cause:** the pre-shared key command was missing on R-BR.
- **Fix:** `crypto isakmp key <PSK> address 203.0.113.2`.
- **Verification:** PC3 reached the server and IPsec packet counters increased.
- **Prevention:** compare both ends line by line.

![Failed ping](screenshots/faults/vpn-ping-fail.png)
![No key in the configuration](screenshots/faults/vpn-no-key.png)
![Zero packets](screenshots/faults/vpn-zero-packets.png)
