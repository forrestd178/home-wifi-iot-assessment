# Home Wi-Fi and IoT Security Assessment

This project is a security assessment of my own home network, including its router, smart devices, and home servers. I used Nmap, the eero app, and manual checks to find 11 issues: five Medium, five Low, and one Informational. I fixed two Medium issues the same day by deleting eight unneeded port forwards and turning off UPnP. The report explains each finding, its evidence, and how to fix it.

Final project for CompTIA PenTest+ (PT0-003), Lewis-Clark State College, December 2026.

**Demo video:** VIDEO_LINK_HERE

**Full report:** [report/Home_WiFi_and_IoT_Security_Assessment.pdf](report/Home_WiFi_and_IoT_Security_Assessment.pdf)

> For education only. All testing was done in an isolated lab I own or on targets built for practice.

For this project, the target was my household's own home network, which is in daily use. It was tested with permission. No passwords were guessed and nothing was exploited.

## Lab diagram

```mermaid
flowchart TD
    I([Internet]) --> R[eero router<br/>192.168.4.1]
    R --> P[Proxmox server<br/>.10]
    R --> Z[ZimaOS server<br/>.167]
    R --> C[Computers, phones,<br/>and printer]
    R --> S[Smart devices<br/>lights, plugs, doorbell, TVs]
    P --> V[Virtual machines and containers<br/>.20, .141 Jellyfin, .186 CasaOS]
```

Everything shares one network, 192.168.4.0/22. That is Finding 5 in the report.

## Key results

| Finding | Severity | Status |
| --- | --- | --- |
| Eight unneeded port forwards | Medium | Fixed |
| UPnP turned on | Medium | Fixed |
| Server apps open without a login | Medium | Open |
| Admin pages use unencrypted HTTP | Medium | Open |
| Smart devices share a network with servers | Medium | Open |

The other six findings are in the report.

Two lessons stood out:

- The quick scan found 7 open ports on the ZimaOS server. The full scan found 23.
- Nmap labeled one service as GoPhish, a phishing tool. Checking by hand showed it was Portainer.

## Skills and tools

- **Skills:** scoping, network discovery, service enumeration, vulnerability analysis, risk rating, remediation, reporting
- **Tools:** Nmap, PowerShell, Firefox, eero app

## Repository contents

| Folder | Contents |
| --- | --- |
| [report](report) | Final report as a PDF |
| [scripts](scripts) | PowerShell script that repeats the scans and hides private data |
| [lab-setup](lab-setup) | Devices, versions, network settings, and setup steps |
| [evidence](evidence) | Cleaned Nmap output and screenshots |

## Setup

See [lab-setup/README.md](lab-setup/README.md) to repeat the scans. Only scan networks you own or have permission to test.

## AI use

I used Claude, an AI assistant made by Anthropic, to help plan the project, write commands and the script, interpret results, and draft the report and these files. I ran the scans, checked the results, and made the changes myself. The report has more detail.
