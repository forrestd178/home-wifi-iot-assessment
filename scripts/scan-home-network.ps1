<#
.SYNOPSIS
    Runs the four Nmap scans used in this assessment and saves cleaned copies.

.DESCRIPTION
    Only run this on a network you own or have permission to test.

    Original results go in the "raw" folder, which Git ignores.
    Cleaned results go in the "clean" folder. MAC addresses and raw service
    fingerprints are removed, because fingerprints can contain device IDs
    and private addresses. Read the cleaned files before sharing them.

.EXAMPLE
    .\scan-home-network.ps1 -Network "192.168.4.0/22" `
        -Devices "192.168.4.1,10,167" -Servers "192.168.4.10,167" `
        -FileServers "192.168.4.167"
#>
param(
    [Parameter(Mandatory)] [string] $Network,      # Whole network, for discovery
    [Parameter(Mandatory)] [string] $Devices,      # Identified devices, common ports
    [Parameter(Mandatory)] [string] $Servers,      # Servers, every TCP port
    [Parameter(Mandatory)] [string] $FileServers,  # Servers with file sharing
    [string] $OutputFolder = "scan-output"
)

if (-not (Get-Command nmap -ErrorAction SilentlyContinue)) {
    Write-Error "Nmap was not found. Install it from https://nmap.org/download.html"
    exit 1
}

$raw   = Join-Path $OutputFolder "raw"
$clean = Join-Path $OutputFolder "clean"
New-Item -ItemType Directory -Force -Path $raw, $clean | Out-Null

# Copy a result without MAC addresses or raw fingerprint lines.
function Save-CleanCopy([string] $Name) {
    $mac = '([0-9A-F]{2}[:-]){5}[0-9A-F]{2}'
    Get-Content (Join-Path $raw $Name) |
        Where-Object { $_ -notmatch '^\s*SF' -and $_ -notmatch 'NEXT SERVICE FINGERPRINT' } |
        ForEach-Object { $_ -replace $mac, 'XX:XX:XX:XX:XX:XX' } |
        Set-Content (Join-Path $clean $Name)
}

Write-Host "1 of 4: Finding devices"
nmap -sn -oN (Join-Path $raw "01-discovery.txt") $Network
Save-CleanCopy "01-discovery.txt"

Write-Host "2 of 4: Checking common ports"
nmap -sV -oN (Join-Path $raw "02-services.txt") $Devices
Save-CleanCopy "02-services.txt"

Write-Host "3 of 4: Checking every TCP port on the servers"
nmap -sV -p- -T4 -oN (Join-Path $raw "03-servers-full.txt") $Servers
Save-CleanCopy "03-servers-full.txt"

Write-Host "4 of 4: Checking file sharing settings"
nmap -p445 --script "smb-protocols,smb2-security-mode" -oN (Join-Path $raw "04-smb.txt") $FileServers
Save-CleanCopy "04-smb.txt"

Write-Host "Done. Cleaned results are in $clean"
