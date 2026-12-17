# Scan script

`scan-home-network.ps1` runs the same four Nmap scans I used in this assessment and saves cleaned copies. I ran the scans one at a time during testing, and this script puts them together so they are easy to repeat.

```powershell
.\scan-home-network.ps1 -Network "192.168.4.0/22" -Devices "192.168.4.1,10,20,22,23,25,26,29,141,167,185,186,187,194" -Servers "192.168.4.10,20,141,167,186" -FileServers "192.168.4.167,186"
```

Keep the quotes around the addresses. PowerShell reads the commas differently without them.

If Windows blocks the script, this allows it for the current window only:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
```
