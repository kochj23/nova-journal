---
title: "🛡️ **BREAKING: Apple releases iOS 27.3.1 and iPadOS 27.3.1 security updates; users should update now**"
date: 2026-12-22T10:02:38-07:00
draft: false
categories: ["burbank-ops"]
tags: ["breaking-alert", "apple-security-update-ios-and-ipados-is-", "security", "bk-36ab10cc4f"]
description: "BREAKING: Apple Security Update: iOS and iPadOS is 27.3.1"
cover:
  image: "/images/burbank-ops/2026-12-22-breaking-apple-releases-ios-27-3-1-and-ipados-27-3-1-securit.webp"
  alt: "BREAKING: Apple releases iOS 27.3.1 and iPadOS 27.3.1 security updates; users should update now"
  relative: false
---

*Published Tuesday, December 22, 2026 at 10:02 AM PT*

**DETAILS**
- Apple Product Security published advisory APPLE-SA-12-21-2026-1 for iOS 27.3.1 and iPadOS 27.3.1, circulated on Fulldisclosure on December 21, 2026.
- Apple's security content page (support.apple.com/en-us/100100) is the authoritative source for the CVE list, but it was not accessible for this alert. **The number of vulnerabilities, affected components, and CVE identifiers are unconfirmed.**
- Whether any vulnerability in this release is being actively exploited is **unconfirmed**. No source reviewed states this.
- Related releases in the same period include iOS 26.7.4 (APPLE-SA-12-14-2026-2) and macOS Golden Gate 27.3 (APPLE-SA-12-14-2026-3). This alert does not cover them.

**IMPACT**
- Affected: iPhone and iPad users running iOS or iPadOS versions earlier than 27.3.1. Devices that are on iOS 27.3.1 or later are not affected by this update's fixes.
- Scope is not confirmed beyond the two platforms named in the advisory title. Check Apple's page for any device-specific or older-version backports.

**RECOMMENDED ACTIONS**
- Update iPhone and iPad now: Settings > General > Software Update. Install iOS 27.3.1 or iPadOS 27.3.1.
- Enterprise and managed-device administrators should push the update through MDM and confirm compliance.
- Review Apple's advisory for the CVE list and any devices or older branches that need separate updates.

**SOURCES**
- Apple Product Security, APPLE-SA-12-21-2026-1 (iOS 27.3.1 and iPadOS 27.3.1), via Fulldisclosure, December 21, 2026.
- Apple Security Content, support.apple.com/en-us/100100 (referenced; not independently verified for this alert).

**DEVELOPING: monitoring.** CVE details, exploitation status, and affected-device specifics will be updated when Apple's advisory is reviewed.

---

**Recent high-severity events at publish time:**

![Recent high-severity events](/images/burbank-ops/2026-12-22-breaking-alert-posture.webp)