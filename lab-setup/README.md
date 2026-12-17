# Lab setup

## Network

| Setting | Value |
| --- | --- |
| Range | 192.168.4.0/22 |
| Subnet mask | 255.255.252.0 |
| Router | eero, 192.168.4.1 |
| Wi-Fi security | WPA2 on 2.4 and 5 GHz, WPA3 on 6 GHz |
| UPnP | On before testing, off after |
| Port forwards | Eight before testing, none after |
| Guest network | Off |

## Servers tested

| Address | System | Notes |
| --- | --- | --- |
| 192.168.4.10 | Proxmox | Hosts virtual machines and containers |
| 192.168.4.20 | Guest on Proxmox | Only SSH was open |
| 192.168.4.141 | Jellyfin on Proxmox | Media server |
| 192.168.4.167 | ZimaOS 1.7.0 | Runs Docker apps |
| 192.168.4.186 | CasaOS on Proxmox | File sharing and dashboard |

Smart devices included lights, plugs, a video doorbell, and TVs. The full inventory is in the report.

## Testing computer

| Software | Version |
| --- | --- |
| Windows PowerShell | 5.1 |
| Nmap | 7.993 |
| Npcap | 1.90 |

## Repeat the scans

1. Get permission from whoever owns the network.
2. Install Nmap for Windows from [nmap.org](https://nmap.org/download.html). The installer includes Npcap.
3. Run `ipconfig` to find your address and subnet mask.
4. Open PowerShell as administrator in the `scripts` folder.
5. Run the script with your own addresses. See the [script notes](../scripts/README.md).
