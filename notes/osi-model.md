# OSI Model - Quick Reference

| Layer | Name       | Examples                     | Common Issues                  |
|-------|------------|------------------------------|--------------------------------|
| 7     | Application| HTTP, DNS, SMTP, FTP         | App config, firewall rules     |
| 6     | Presentation| SSL/TLS, encryption         | Certificate problems           |
| 5     | Session    | NetBIOS, RPC                 | Session timeouts               |
| 4     | Transport   | TCP, UDP                     | Port blocked, high latency     |
| 3     | Network    | IP, ICMP, routers            | Wrong IP, routing, no gateway  |
| 2     | Data Link  | Ethernet, MAC, switches      | Cable, switch port, VLAN       |
| 1     | Physical   | Cables, Wi-Fi radio          | Unplugged, bad cable, signal   |

When troubleshooting, start from the bottom and work up.
