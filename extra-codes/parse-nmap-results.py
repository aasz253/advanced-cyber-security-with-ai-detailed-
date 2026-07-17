#!/usr/bin/env python3
"""
Nmap XML Results Parser
Author: Antony Sifuna
Description: Parses Nmap XML output and summarizes open ports, OS, and services.
Usage: python3 parse-nmap-results.py <nmap-output.xml>
"""

import sys
import xml.etree.ElementTree as ET
from datetime import datetime

def parse_nmap_xml(xml_file):
    tree = ET.parse(xml_file)
    root = tree.getroot()

    print("=" * 60)
    print("NMAP SCAN RESULTS SUMMARY")
    print("Generated:", root.get('startstr', 'N/A'))
    print("=" * 60)

    # Host info
    for host in root.findall('host'):
        status = host.find('status')
        addr = host.find('address')
        if status is not None and addr is not None:
            print(f"\nTarget: {addr.get('addr')} ({addr.get('addrtype', 'N/A')})")
            print(f"Status: {status.get('state')} | Reason: {status.get('reason')}")

        # OS Detection
        os_elem = host.find('os')
        if os_elem is not None:
            for osmatch in os_elem.findall('osmatch'):
                print(f"OS: {osmatch.get('name')} (accuracy: {osmatch.get('accuracy')}%)")

        # Open Ports
        ports = host.find('ports')
        if ports is not None:
            print("\nOpen Ports:")
            print(f"{'PORT':<10} {'STATE':<8} {'SERVICE':<15} {'VERSION'}")
            print("-" * 60)
            for port in ports.findall('port'):
                state = port.find('state')
                svc = port.find('service')
                if state is not None and state.get('state') == 'open':
                    port_id = f"{port.get('protocol', 'tcp')}/{port.get('portid')}"
                    svc_name = svc.get('name', '') if svc is not None else ''
                    svc_prod = svc.get('product', '') if svc is not None else ''
                    svc_ver = svc.get('version', '') if svc is not None else ''
                    version_str = f"{svc_prod} {svc_ver}".strip()
                    print(f"{port_id:<10} {'open':<8} {svc_name:<15} {version_str}")

        # Script Results
        for hostscript in host.findall('hostscript'):
            for script in hostscript.findall('script'):
                print(f"\nNSE Script: {script.get('id')}")
                print(f"  Output: {script.get('output')}")

    print("\n" + "=" * 60)

if __name__ == '__main__':
    if len(sys.argv) != 2:
        print("Usage: python3 parse-nmap-results.py <nmap-output.xml>")
        sys.exit(1)
    parse_nmap_xml(sys.argv[1])
