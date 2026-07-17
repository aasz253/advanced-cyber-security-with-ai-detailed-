# Day 1 — Advanced Nmap Enumeration of Windows Server VM

**Author:** Antony Sifuna  
**Course:** Advanced Cybersecurity Journey  
**Date:** 17 July 2026  

---

## Overview

Day 1 of the advanced cybersecurity journey focuses on **Nmap reconnaissance and enumeration** against a Windows Server VM. This is the foundational skill set for penetration testing, red teaming, and defensive security auditing.

---

## Folder Structure

```
day 1/
├── README.md                        ← You are here
├── advanced-nmap-scan-report.md     ← Full professional scan report
└── extra-codes/
    ├── nmap-automation.sh           ← Automated full recon script
    ├── quick-recon.sh               ← Fast one-shot recon script
    ├── nse-windows-enum.nse         ← Custom NSE script for Windows enumeration
    ├── parse-nmap-results.py        ← Python XML parser for scan results
    └── scan-cheatsheet.txt          ← Quick-reference Nmap cheatsheet
```

---

## What You'll Learn

| # | Skill | Command/Flag |
|---|-------|-------------|
| 1 | Host Discovery | `nmap -sn` |
| 2 | TCP SYN Scan | `nmap -sS` |
| 3 | Version Detection | `nmap -sV` |
| 4 | OS Fingerprinting | `nmap -O` |
| 5 | Aggressive Scan | `nmap -A` |
| 6 | NSE Scripting | `nmap --script=...` |
| 7 | UDP Scan | `nmap -sU` |
| 8 | Timing Optimization | `nmap -T3/-T4/-T5` |
| 9 | Output Export | `nmap -oN/-oX/-oG/-oA` |
| 10 | Report Writing | Markdown report |

---

## Quick Start

```bash
# 1. Make scripts executable
chmod +x extra-codes/*.sh extra-codes/*.py

# 2. Run full automated recon (replace IP)
sudo ./extra-codes/nmap-automation.sh 192.168.1.10

# 3. Or run a quick one-shot scan
sudo ./extra-codes/quick-recon.sh 192.168.1.10

# 4. Parse results (if XML output exists)
python3 extra-codes/parse-nmap-results.py nmap_results_*/09-full-export.xml
```

---

## Report

The full professional scan report is in **[advanced-nmap-scan-report.md](./advanced-nmap-scan-report.md)**. After running scans against your Windows Server VM, replace placeholder IPs (`192.168.X.X`) with your actual results.

---

## Tools Used

- **Nmap** — Network Mapper (recon & enumeration)
- **Python 3** — Result parsing
- **Bash** — Automation scripts
- **Markdown** — Professional documentation

---

> _"Reconnaissance is 80% of a penetration test. The more you know about your target, the more effective your attack will be."_
