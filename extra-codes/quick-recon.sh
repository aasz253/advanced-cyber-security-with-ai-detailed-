#!/bin/bash
#===============================================================================
# Quick Target Reconnaissance Script
# Author: Antony Sifuna
# Description: Fast one-shot Nmap recon — runs SYN, version, OS, and NSE SMB
# Usage: ./quick-recon.sh <TARGET_IP>
#===============================================================================

TARGET=$1
OUTDIR="recon_$TARGET"
mkdir -p "$OUTDIR"

echo "=== Quick Recon on $TARGET ==="

sudo nmap -sS -sV -O --script=smb-os-discovery,smb-enum-shares \
    -oA "$OUTDIR/recon" "$TARGET"

echo "Done. Open $OUTDIR/recon.nmap to view results."
