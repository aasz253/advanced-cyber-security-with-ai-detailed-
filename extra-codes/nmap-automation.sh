#!/bin/bash
#===============================================================================
# Advanced Nmap Scan Automation Script
# Author: Antony Sifuna
# Description: Automates full Nmap reconnaissance against a Windows Server target
# Usage: ./nmap-automation.sh <TARGET_IP>
#===============================================================================

if [ -z "$1" ]; then
    echo "Usage: $0 <TARGET_IP>"
    exit 1
fi

TARGET=$1
OUTPUT_DIR="nmap_results_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUTPUT_DIR"

echo "[*] Creating output directory: $OUTPUT_DIR"

# 1. Host Discovery
echo "[1/9] Running host discovery..."
nmap -sn "$TARGET/24" -oN "$OUTPUT_DIR/01-host-discovery.txt"

# 2. TCP SYN Scan
echo "[2/9] Running TCP SYN scan..."
sudo nmap -sS "$TARGET" -oN "$OUTPUT_DIR/02-tcp-syn-scan.txt"

# 3. Version Detection
echo "[3/9] Running version detection..."
sudo nmap -sV "$TARGET" -oN "$OUTPUT_DIR/03-version-detection.txt"

# 4. OS Fingerprinting
echo "[4/9] Running OS fingerprinting..."
sudo nmap -O "$TARGET" -oN "$OUTPUT_DIR/04-os-fingerprinting.txt"

# 5. Aggressive Scan
echo "[5/9] Running aggressive scan..."
sudo nmap -A "$TARGET" -oN "$OUTPUT_DIR/05-aggressive-scan.txt"

# 6. NSE Script Scan
echo "[6/9] Running NSE script scans..."
sudo nmap --script=vuln "$TARGET" -oN "$OUTPUT_DIR/06-nse-vuln.txt"
sudo nmap --script=smb-enum-shares,smb-os-discovery "$TARGET" \
    -oN "$OUTPUT_DIR/06-nse-smb-enum.txt"

# 7. UDP Scan
echo "[7/9] Running UDP scan..."
sudo nmap -sU --top-ports 50 "$TARGET" -oN "$OUTPUT_DIR/07-udp-scan.txt"

# 8. Timing Templates
echo "[8/9] Running scans with timing templates..."
sudo nmap -T3 "$TARGET" -oN "$OUTPUT_DIR/08-timing-T3.txt"
sudo nmap -T4 "$TARGET" -oN "$OUTPUT_DIR/08-timing-T4.txt"

# 9. All Formats Export
echo "[9/9] Exporting all formats..."
sudo nmap -oA "$OUTPUT_DIR/09-full-export" "$TARGET"

echo ""
echo "[+] Scan complete! All results saved to: $OUTPUT_DIR"
echo "    Directory contents:"
ls -lh "$OUTPUT_DIR"
