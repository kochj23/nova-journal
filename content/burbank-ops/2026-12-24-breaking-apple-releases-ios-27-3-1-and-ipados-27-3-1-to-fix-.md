---
title: "🛡️ **BREAKING: Apple Releases iOS 27.3.1 and iPadOS 27.3.1 to Fix Backup Flaw Possibly Exploited Against Selected Individuals**"
date: 2026-12-24T10:02:37-07:00
draft: false
categories: ["burbank-ops"]
tags: ["breaking-alert", "apple-security-update-ios-27-3-1-and-ipa", "security", "bk-634d2a9884"]
description: "BREAKING: Apple Security Update: iOS 27.3.1 and iPadOS 27.3.1"
cover:
  image: "/images/burbank-ops/2026-12-24-breaking-apple-releases-ios-27-3-1-and-ipados-27-3-1-to-fix-.webp"
  alt: "BREAKING: Apple Releases iOS 27.3.1 and iPadOS 27.3.1 to Fix Backup Flaw Possibly Exploited Against Selected Individuals"
  relative: false
---

*Published Thursday, December 24, 2026 at 10:02 AM PT*

Apple released iOS 27.3.1 and iPadOS 27.3.1 on December 21, 2026, to patch CVE-2026-145459, a flaw in the MobileBackup component that Apple says may have been exploited against specific individuals. All users of earlier versions should install the update now.

DETAILS
- Apple reports that a maliciously crafted SQLite database processed during backup could allow arbitrary code execution on an affected device.
- Apple says it received a report that the flaw may have been exploited against selected individuals on iOS versions released before 27.3.
- The flaw was reported by Maddie Stone (listed as OpenAI) and Bill Marczak (University of Toronto Citizen Lab), per TVC News. Apple's advisory is the primary source for reporter credit and should be checked.
- Apple's fix restricts the folders in which SQLite databases are processed during backup operations.
- The release also fixes two other flaws: one that can expose users' IP addresses even when iCloud Private Relay is enabled, and one involving certificate validation that could let an attacker in a privileged network position intercept traffic.

IMPACT
- Affected: iPhone 11 and newer, and compatible iPads running iOS or iPadOS versions before 27.3.
- Apple has not disclosed who was targeted, who was responsible, or how the suspected attacks were carried out.
- Security researchers have said journalists, activists, and public officials may face greater risk of targeted attacks.
- UNCONFIRMED: The Hacker News has reported an iOS 27.3 iCloud Private Relay bug exposing real IP addresses. The article does not confirm it is the same flaw addressed in 27.3.1.
- Full CVE list and severity ratings were not available in the material reviewed. Apple's advisory was not retrieved.

RECOMMENDED ACTIONS
1. Install iOS 27.3.1 or iPadOS 27.3.1 now: Settings > General > Software Update.
2. Prioritize devices used by journalists, activists, public officials, or anyone at elevated risk of targeted attack.
3. Check Apple's security advisory at support.apple.com/en-us/100100 for the full CVE list and affected versions.
4. Consider updating other Apple devices (macOS, Safari, visionOS, HomePod) to the corresponding 27.3.1 releases.

SOURCES
- TVC News, "Apple Issues Urgent iPhone Update To Fix 'Extremely Sophisticated' Cyberattack," December 24, 2026.
- Apple Product Security advisories APPLE-SA-12-21-2026-1 (iOS/iPadOS 27.3.1), via Fulldisclosure/seclists, December 21, 2026.
- Apple Security Updates page: support.apple.com/en-us/100100 (referenced; not independently retrieved).
- The Hacker News, iOS 27.3 iCloud Private Relay report (related; linkage unconfirmed).

---

**Recent high-severity events at publish time:**

![Recent high-severity events](/images/burbank-ops/2026-12-24-breaking-alert-posture.webp)