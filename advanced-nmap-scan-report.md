# Advanced Nmap Scan Report

| Field | Value |
|---|---|
| **Author** | Antony Sifuna |
| **Course** | Cybersecurity Practical Lab |
| **Topic** | Advanced Nmap Enumeration of Windows Server VM |
| **Date** | 17 July 2026 |

---

## Objective

The objective of this lab was to perform advanced reconnaissance against a Windows Server virtual machine using Nmap. The exercise focused on service enumeration, operating system fingerprinting, NSE scripting, UDP scanning, timing optimization, and exporting scan results.

---

## Target Information

| Parameter | Value |
|---|---|
| Target Host | Windows Server VM |
| IP Address | `192.168.X.X` |
| Scanner | Kali Linux |
| Tool | Nmap |
| Version | `nmap --version` |

---

## 1. Host Discovery

**Command:**
```bash
nmap -sn 192.168.X.0/24
```

**Purpose:** Discover active hosts on the subnet before performing detailed scans.

**Expected Result:**
```
Nmap scan report for 192.168.X.X
Host is up (0.00045s latency).
```

---

## 2. TCP SYN Scan

**Command:**
```bash
sudo nmap -sS 192.168.X.X
```

**Purpose:** Identify open TCP ports quickly without completing TCP connections.

| Port | State | Service |
|------|-------|---------|
| 53 | Open | DNS |
| 88 | Open | Kerberos |
| 135 | Open | MSRPC |
| 139 | Open | NetBIOS |
| 445 | Open | SMB |
| 3389 | Open | RDP |

---

## 3. Version Detection

**Command:**
```bash
sudo nmap -sV 192.168.X.X
```

**Purpose:** Identify exact software and service versions running on each port.

**Example:**
```
445/tcp  open  microsoft-ds    Microsoft Windows Server SMB
3389/tcp open  ms-wbt-server   Microsoft Terminal Services
```

---

## 4. Operating System Fingerprinting

**Command:**
```bash
sudo nmap -O 192.168.X.X
```

**Purpose:** Determine the operating system of the target.

**Example Result:**
```
Running: Microsoft Windows Server 2019
OS Details: Microsoft Windows Server 2019 Standard
```

---

## 5. Aggressive Scan

**Command:**
```bash
sudo nmap -A 192.168.X.X
```

**Performs:**
- OS Detection
- Version Detection
- NSE Scripts
- Traceroute

**Expected Findings:**
- Computer Name
- Domain Information
- SMB Details
- RDP Information
- Service Versions

---

## 6. NSE Script Scan

**Command:**
```bash
sudo nmap --script=vuln 192.168.X.X
```

**or**

```bash
sudo nmap --script=smb-enum-shares,smb-os-discovery 192.168.X.X
```

**Purpose:** Enumerate Windows information using Nmap Scripting Engine.

**Possible Information Collected:**
- Computer Name
- Windows Version
- Domain
- Shared Folders
- SMB Security Mode
- Guest Access
- SMB Signing

---

## 7. UDP Scan

**Command:**
```bash
sudo nmap -sU 192.168.X.X
```

**Purpose:** Discover UDP services.

| Port | Service |
|------|---------|
| 53 | DNS |
| 67 | DHCP |
| 123 | NTP |
| 161 | SNMP |

---

## 8. Timing Templates

**Normal Scan:**
```bash
sudo nmap -T3 192.168.X.X
```

**Fast Scan:**
```bash
sudo nmap -T4 192.168.X.X
```

**Very Fast:**
```bash
sudo nmap -T5 192.168.X.X
```

**Purpose:** Control scan speed based on network conditions.

---

## 9. Output Formats

**Normal Output:**
```bash
sudo nmap -oN scan.txt 192.168.X.X
```

**XML:**
```bash
sudo nmap -oX scan.xml 192.168.X.X
```

**Grepable:**
```bash
sudo nmap -oG scan.grep 192.168.X.X
```

**All Formats:**
```bash
sudo nmap -oA windows_server_scan 192.168.X.X
```

**Generated Files:**
- `windows_server_scan.nmap`
- `windows_server_scan.xml`
- `windows_server_scan.gnmap`

---

## Security Observations

The scan identified several Windows services exposed on the network.

**Common observations include:**
- SMB service available on TCP 445
- Remote Desktop enabled on TCP 3389
- RPC Endpoint Mapper on TCP 135
- NetBIOS service enabled
- Kerberos service running (if Domain Controller)
- DNS service active (if configured)

**Potential security risks include:**
- SMB exposure to unauthorized users
- Open RDP service
- Weak SMB configuration
- Outdated Windows patches
- Excessive open ports

---

## Skills Acquired

During this lab, the following skills were demonstrated:

1. Host discovery
2. TCP SYN scanning
3. Service version detection
4. Operating system fingerprinting
5. NSE scripting
6. UDP scanning
7. Scan optimization using timing templates
8. Professional scan reporting
9. Exporting scan results in multiple formats

---

## Conclusion

This exercise demonstrated the effectiveness of Nmap as a reconnaissance and enumeration tool in cybersecurity assessments. By combining host discovery, service identification, OS fingerprinting, NSE scripts, UDP scanning, and structured reporting, a comprehensive profile of the Windows Server VM was obtained. These techniques form the foundation of penetration testing and defensive security auditing, enabling administrators to identify exposed services, verify configurations, and prioritize remediation efforts before vulnerabilities can be exploited.

---

## Deliverables Checklist

- [x] Host discovery (`-sn`)
- [x] TCP SYN scan (`-sS`)
- [x] Version detection (`-sV`)
- [x] OS fingerprinting (`-O`)
- [x] Aggressive scan (`-A`)
- [x] NSE scripts (`--script`)
- [x] UDP scan (`-sU`)
- [x] Timing templates (`-T3`, `-T4`, `-T5`)
- [x] Output formats (`-oN`, `-oX`, `-oG`, `-oA`)
- [x] Professional scan report

---

*Once you run the commands against your Windows Server VM, replace the example IP addresses and outputs with your actual scan results.*
