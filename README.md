# Multi-site company network

Head office and branch lab built in Cisco Packet Tracer.

![Topology](docs/topology.png)

## Features

- VLANs, trunks and inter-VLAN routing
- DHCP and DNS
- OSPF at head office, eBGP with the ISP
- NAT overload
- IPsec site-to-site VPN
- ACL filtering, SSH restricted to IT, port security and DHCP snooping

## Run it

Open `lab/network.pkt` in Packet Tracer and wait for the links to come up.
Passwords and keys in the lab file are throwaway values.

## Documentation

- [Addressing plan](docs/addressing.md)
- [Device configurations](configs/)
- [Troubleshooting report](docs/troubleshooting.md)

## Limitations

Simulated lab. ACL filtering instead of a firewall appliance, one link per site,
no redundancy, DH group 5. DHCP snooping and SSH settings cover what Packet Tracer supports.

## Test results

### DHCP lease

![DHCP lease](docs/screenshots/01-dhcp.png)

### Intranet by name

![Intranet by name](docs/screenshots/02-dns-web.png)

### Intranet from the branch

![Branch PC address](docs/screenshots/03-vpn-web1.png)

![Intranet from the branch](docs/screenshots/03-vpn-web2.png)

### Internet through NAT

![Internet through NAT](docs/screenshots/04-internet.png)

### Users blocked from IT

![Users blocked from IT](docs/screenshots/05-acl-block.png)

### SSH allowed from IT

![SSH allowed from IT](docs/screenshots/06-ssh-it.png)

### SSH refused from users

![SSH refused from users](docs/screenshots/07-ssh-refused.png)

### OSPF neighbor

![OSPF neighbor](docs/screenshots/08-ospf.png)

### BGP neighbors

![BGP neighbors](docs/screenshots/09-bgp.png)

### VPN packet counters

![VPN packet counters](docs/screenshots/10-vpn-counters.png)

### NAT translations

![NAT translations](docs/screenshots/11-nat.png)

### Port security and DHCP snooping

![Port security and DHCP snooping](docs/screenshots/12-port-security.png)

### Branch users blocked from IT and management

![Branch ACL](docs/screenshots/13-branch-acl.png)
