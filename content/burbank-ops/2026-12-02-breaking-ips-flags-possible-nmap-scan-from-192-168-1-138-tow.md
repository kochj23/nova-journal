---
title: "🛡️ **BREAKING: IPS Flags Possible Nmap Scan from 192.168.1.138 Toward 192.168.1.1 (Unconfirmed, Blocked)**"
date: 2026-12-02T02:44:56-07:00
draft: false
categories: ["burbank-ops"]
tags: ["breaking-alert", "ips-2024364-et-scan-possible-nmap-user-a", "security", "bk-a8f8786129"]
description: "BREAKING: IPS: 2024364 ET SCAN Possible Nmap User-Agent Observed (192.168.1.1)"
cover:
  image: "/images/operations/2026-12-02-breaking-ips-flags-possible-nmap-scan-from-192-168-1-138-tow.webp"
  alt: "**BREAKING: IPS Flags Possible Nmap Scan from 192.168.1.138 Toward 192.168.1.1 (Unconfirmed, Blocked)**"
  relative: false
---

*Published Wednesday, December 02, 2026 at 02:44 AM PT*

![**BREAKING: IPS Flags Possible Nmap Scan from 192.168.1.138 Toward 192.168.1.1 (Unconfirmed, Blocked)**](/images/operations/2026-12-02-breaking-ips-flags-possible-nmap-scan-from-192-168-1-138-tow.webp)

An IPS rule matched a possible Nmap User-Agent in outbound traffic from internal host 192.168.1.138 to 192.168.1.1. The IPS blocked the traffic. Scanning is not confirmed. Owners of 192.168.1.138 should confirm whether a scanning tool was run from that host, and security should review the host.

**DETAILS**
- Signature ET SCAN Possible Nmap User-Agent Observed (SID 2024364) fired on traffic from 192.168.1.138 to 192.168.1.1.
- Recorded action: blocked. Recorded direction: outbound.
- The signature matches an HTTP User-Agent string associated with Nmap. This is a pattern match, not proof of malicious scanning or of an attack.
- Not available in the alert data: timestamp, destination port, full HTTP payload, and the user or process on 192.168.1.138.
- Internal alert records reference earlier internal scan alerts involving 192.168.1.138 and 192.168.1.9. I reviewed only the titles of those records, not their contents, so I cannot confirm any link to this event.

**IMPACT**
- Based on available data, the activity is limited to one source host, 192.168.1.138.
- 192.168.1.1 is typically the network gateway. If so, the target is network infrastructure, which raises the priority of this alert.
- The available material does not establish whether this was authorized testing, a misconfigured tool, or malware.
- Nothing in the available material indicates successful access, data loss, or lateral movement.

**RECOMMENDED ACTIONS**
1. Identify the owner of 192.168.1.138 and ask whether Nmap or another scanning tool was run.
2. Pull the full IPS and firewall log entries for this event, including timestamp, destination port, protocol, and full User-Agent string.
3. Check 192.168.1.138 for unexpected processes, new accounts, and unusual outbound connections.
4. Confirm 192.168.1.1 is the gateway, and review its logs for other traffic from 192.168.1.138 over the past 7 days.
5. If the activity is unauthorized and unexplained, isolate 192.168.1.138 pending investigation.

**SOURCES**
- Trigger: IPS alert, Emerging Threats ruleset, SID 2024364.
- Context: internal operations alert records (titles only; contents not reviewed).

---

**Recent high-severity events at publish time:**

![Recent high-severity events](/images/burbank-ops/2026-12-02-breaking-alert-posture.webp)