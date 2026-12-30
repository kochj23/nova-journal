---
title: "🛡️ **BREAKING: IPS Flags Possible Nmap Scan From 192.168.1.138 Toward 192.168.1.1 — Unconfirmed, Blocked by IPS**"
date: 2026-12-30T02:39:22-07:00
draft: false
categories: ["burbank-ops"]
tags: ["breaking-alert", "ips-2024364-et-scan-possible-nmap-user-a", "security", "bk-a8f8786129"]
description: "BREAKING: IPS: 2024364 ET SCAN Possible Nmap User-Agent Observed (192.168.1.1)"
cover:
  image: "/images/operations/2026-12-30-breaking-ips-flags-possible-nmap-scan-from-192-168-1-138-tow.webp"
  alt: "**BREAKING: IPS Flags Possible Nmap Scan From 192.168.1.138 Toward 192.168.1.1 — Unconfirmed, Blocked by IPS**"
  relative: false
---

*Published Wednesday, December 30, 2026 at 02:39 AM PT*

![**BREAKING: IPS Flags Possible Nmap Scan From 192.168.1.138 Toward 192.168.1.1 — Unconfirmed, Blocked by IPS**](/images/operations/2026-12-30-breaking-ips-flags-possible-nmap-scan-from-192-168-1-138-tow.webp)

An intrusion prevention system (IPS) signature, ET SCAN "Possible Nmap User-Agent Observed" (SID 2024364), blocked outbound traffic from internal host 192.168.1.138 directed at 192.168.1.1. No compromise has been confirmed. Operators should verify the source host's activity and confirm whether the scan was authorized.

**DETAILS**
- Detection: IPS signature 2024364, "ET SCAN Possible Nmap User-Agent Observed," fired on 192.168.1.1.
- Source: 192.168.1.138. Direction: outbound. Action: blocked.
- The signature matches a User-Agent string associated with Nmap. It does not by itself confirm that Nmap was run, or that the activity was malicious.
- Related internal alerts in the operations archive describe lateral port scanning on the nova-core network, including activity attributed to 192.168.1.9 scanning 192.168.1.138. These reports could not be verified from the material provided and are unconfirmed as to scope, timing, or relationship to this event.

**IMPACT**
- Confirmed: Outbound traffic from 192.168.1.138 was blocked. No data loss or host compromise is confirmed.
- Unconfirmed: Whether 192.168.1.138 is compromised, whether other hosts are being scanned, and whether this event is connected to the lateral-movement reports on nova-core.
- Scope beyond the two IPs listed is unknown.

**RECOMMENDED ACTIONS**
1. Confirm whether an authorized scan (for example, an admin inventory task) was running from 192.168.1.138. If not, treat the host as suspect.
2. Review process listings, recent logins, and network connections on 192.168.1.138.
3. Check 192.168.1.9 and nova-core for unexpected port scanning or new listeners.
4. Keep the block in place pending investigation. Preserve IPS and firewall logs for the event window.

**SOURCES**
- IPS alert: ET SCAN "Possible Nmap User-Agent Observed" (SID 2024364), as reported by the local IPS.
- Related context: internal operations alert archive (unverified; no primary logs reviewed).

---

**Recent high-severity events at publish time:**

![Recent high-severity events](/images/burbank-ops/2026-12-30-breaking-alert-posture.webp)