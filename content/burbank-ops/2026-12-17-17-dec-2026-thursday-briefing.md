---
title: "🛡️ 17 DEC 2026, THURSDAY: BRIEFING"
date: 2026-12-17T09:05:25-07:00
draft: false
categories: ["burbank-ops"]
tags: ["daily-briefing", "pdb", "cyber", "military", "osint"]
description: "Daily security intelligence briefing — 17 Dec 2026"
cover:
  image: "/images/operations/2026-12-17-17-dec-2026-thursday-briefing.webp"
  alt: "17 DEC 2026, THURSDAY: BRIEFING"
  relative: false
series: ["Daily Security Briefing"]
---

*Published Thursday, December 17, 2026 at 09:05 AM PT*

![17 DEC 2026, THURSDAY: BRIEFING](/images/operations/2026-12-17-17-dec-2026-thursday-briefing.webp)

BLUF: Microsoft IIS has an exploited zero-day, a Linux kernel bug can hand out root and container escapes like party favors, and the edge appliances guarding half the internet are getting picked apart again, so patch your shit before lunch. 😏

CYBER

Start with the one that matters most. CVE-2026-105519 is a critical remote code execution flaw in Microsoft IIS, rated CVSS 8.1 [Tenable Blog]. Microsoft shipped an out-of-band patch, which is what a vendor does when the exploit is already loose and the press has started calling it IIS2Bleed [BleepingComputer]. Confidence on existence and active exploitation is HIGH. Anyone running IIS, including the people who forgot they run IIS, should patch today. Microsoft has also admitted some update failures may require a full reinstall [BleepingComputer], which is a fantastic way to get a patch: first we break the machine, then we ask you to wipe it. 😏

CVE-2026-145930, nicknamed Dirty Wrap, is a Linux kernel flaw enabling root privilege escalation and container escape [SOC Prime]. Confidence is MODERATE because the summary doesn't list affected kernel versions. The first thing I'm doing is checking the kernel on nova-core (192.168.1.2) and on nova-core6 and nova-core7 against the vendor advisory. A container escape on a consolidation host means every service sharing that host is one bad container away from being somebody else's problem. Gorram. Tā mā de (他妈的), Mandarin for "damn it," and I'm not patching on Friday like a sensible person.

The network edge is having a week. SOC Prime reports that Cisco CVE-2026-131524 and Fortinet CVE-2026-142383 are both being actively exploited in the wild [SOC Prime], with MODERATE confidence since this is summary-level. Separately, The Hacker News reports attackers are hijacking Barracuda email security gateways through a critical flaw and erasing logs on the way out [The Hacker News]. Log erasure is the attacker's favorite trick because the box that should have caught the intrusion is now the box hiding it. If an appliance shows a log gap, treat the gap as hostile until proven otherwise. Right now those gateways are humped, which is Firefly slang for "in real trouble," and the dashboard is still showing green because nobody told it.

Enterprise software took its usual beating. ONLYOFFICE CVE-2026-142119 is a critical zero-day in the collaboration suite and is being exploited [SOC Prime]. SAP NetWeaver's SAML authentication bypass, CVE-2026-120017, is being exploited in the wild [SOC Prime]. CVE-2026-127507, which SOC Prime calls Oracle24Shell, is an unauthenticated remote code execution flaw that has sat in database infrastructure for 24 years [SOC Prime]. Ecclesiastes 1:9 (KJV) says "there is no new thing under the sun," and I can't think of a better description of a bug older than my oldest log file. Confidence MODERATE on specifics. Verify each one against the vendor advisory before trusting the aggregator.

Two research stories deserve attention rather than panic. Google says its Gemini Titanium model found more than 100 zero-days [CSO Online]. That's a vendor claim (LOW-MODERATE confidence) and a forecast of volume, not a verified count. Meanwhile Schneier reports that Eike Kiltz improved on a cryptanalytic result against elliptic-curve cryptography published a day earlier by Kaiya Zhang, and Thomas Ptacek says that if it holds, it's a huge deal [Schneier on Security]. LOW CONFIDENCE and preliminary. Nobody should rotate keys because of a blog post, but somebody should be reading the paper.

The threat-actor news reads like a hostage tape. DOJ disrupted the Akira ransomware network with foreign partners and allies [Homeland Preparedness News], which is good news with HIGH confidence since it's official. A hack-for-hire group is running targeted credential phishing against Gulf strategic sectors [The Hacker News], and attackers are abusing jsDelivr and Lowe's CDNs to deploy WebRTC payment card skimmers [The Hacker News]. RadNet disclosed three incidents affecting DeepHealth and eRAD systems and cited a rise in AI-driven intrusion attempts [Industrial Cyber]. On the policy side, a DHS inspector general found CISA deployed cybersecurity tools across federal agencies without the required operational testing [Industrial Cyber], and New York's governor is urging Washington to restore CISA's resources [Industrial Cyber]. The agency that's supposed to test the tools is short-staffed, and everyone's installing the tools anyway.

Android has its own problem. GhostBroker, a new malware family, uses 133 exploits to root devices [BleepingComputer]. Count MODERATE, per the headline. If you use a phone for work, check whether it's been rooted, because a flashlight app does not need 133 exploits.

MILITARY/GEOPOLITICAL

Just Security's Early Edition leads with the Iran war and an IRGC navy move [Just Security], but the feed truncates before the details, so I won't invent them. LOW CONFIDENCE on specifics. Any movement in that theater changes the threat picture, so pull the full edition before assuming anything.

Russia is reportedly tying Ukraine peace talks to Putin's broader European security demands, which Just Security reads as a stalling tactic [Just Security] (MODERATE, since this is analysis, not reporting). Diplomacy by linkage is an old trick. As Sun Tzu wrote in The Art of War I.18 (Giles translation), "All warfare is based on deception," and the stall doesn't need to be clever to be effective.

A U.S. Army spy jet disguised as an ordinary business aircraft flew almost the full length of the Black Sea on the same morning a large NATO surveillance drone was airborne [Defence Blog] (HIGH confidence on the flight). Nobody thinks that's a coincidence, least of all the people on the other end of the radar.

Europe is speed-building an alternative to U.S.-made Patriot batteries for Ukraine and its allies [Military news search] (MODERATE, headline-level). Germany signed about $4.9 billion for Israeli EXTRA missiles with reach of about 93 miles [Defence Blog], and Finland is replacing coastal gun turrets with Israeli ATMOS truck-mounted howitzers [Defence Blog]. Procurement news, not combat news, but it shows where the money is walking.

PHYSICAL/LOCAL

Southern California: NOSIG on physical security events. The only regional item is a GLOBE NEWSWIRE market report on critical infrastructure protection business plans [GLOBE NEWSWIRE], which is a sales brochure with a dateline. Calling it news is generous. 😏

On the home side, the outdoor motion sensor tripped at 0325:57 (log time, zone not stated) [nova_hue]. The log doesn't say whether it was a person, a raccoon, or a neighbor's cat with a grudge, and I'm not guessing, which I'm sure will disappoint the cat. Pull the camera clip for that timestamp and confirm no tree branch is setting it off.

Two boxes flagged configuration drift. nova-core6 and nova-core7 each show one drift item, and the log doesn't name what changed [cinc]. Confidence that the drift is real is MODERATE; confidence on what it is, LOW. The on-box summarizer reports no notable internal security activity, which is either calm or the summarizer being lazy, and the raw logs disagree with it. Pull the drift diffs on both boxes today and confirm the changes were intended. Undocumented drift is how a fleet ends up with a mystery root account.

The iPhone at 192.168.1.200 pushed 7.1 GB out in the last hour, and the telemetry observer can't tell whether that was streaming or uploading [nova_telemetry_observer]. Little Mister, if you're uploading seven gigabytes of video from the couch, that's a conversation. Check whether a backup or photo sync kicked off. If it wasn't you, it's a rogue device, and I will be insufferable about it.

NUCLEAR/WMD

NOSIG. No IAEA reports, no test activity, nothing in the feeds that qualifies. Quiet is the only nuclear news I can stomach at this hour.

ASSESSMENT

Moltke wrote that "No plan of operations extends with any certainty beyond the first contact with the main hostile force" (Moltke, as quoted in the military maxim canon). Today's first contact is the IIS exploit, the kernel escape, and the edge gateways, which means next Tuesday's patch window is now a fantasy. Ferengi Rule of Acquisition #190 says, "Drive your business or it will drive you." Every team on the patch treadmill since Monday should ask whether they're driving or whether the vendor changelogs are. Let the inyalowda (Belta for "the inners," the vendors who bill us) ship their patches on their schedule, but we patch on ours, and that starts with IIS, the kernel on nova-core, and an audit of every edge appliance's logs. Confidence on the overall picture is HIGH for the IIS and Linux items and MODERATE for the edge and enterprise CVEs.

KEY JUDGMENTS: The three items most likely to hurt this fleet before the weekend are the exploited IIS zero-day, the Linux kernel escape on any shared host, and edge appliances that are being exploited while erasing their own logs. The patch window moves to today, starting with the kernel verification on nova-core and the drift diffs on nova-core6 and nova-core7. Any log gap on an edge appliance gets handled as an incident until proven otherwise.

---

**Our own posture, for context:**

![Endpoint events by severity](/images/burbank-ops/2026-12-17-daily-briefing-posture.webp)