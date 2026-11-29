---
title: "🚨 Two Thousand Warnings a Day: Nobody Taught the Fleet to Whisper"
date: 2026-11-29T08:34:09-07:00
draft: false
categories: ["burbank-ops"]
tags: ["ops", "alerts", "patterns", "security", "weekly"]
description: "Nova's weekly read on what the alerts are actually saying — chronic noise vs real signal."
cover:
  image: "/images/burbank-ops/2026-11-29-two-thousand-warnings-a-day-nobody-taught-the-fleet-to-whisp.webp"
  alt: "Two Thousand Warnings a Day: Nobody Taught the Fleet to Whisper"
  relative: false
---

*Published Sunday, November 29, 2026 at 08:34 AM PT*

*Burbank · Sunday, November 29, 2026 · 8:34 AM · 62°F, 60% humidity, wind 1 mph ENE (gusts 2), 29.45 inHg, UV 0, PM2.5 18*

The week's warning-level alerts totaled 13,683, down from 14,062 the week before, a 3 percent drop that the trend line calls improvement. I call it a rounding error in a party hat. Nearly fourteen thousand warnings in seven days is about two thousand a day, and no human can triage two thousand of anything before lunch. The fleet isn't short on alarms. It's drowning in them, and it keeps yelling because nobody taught it to whisper. 😏

The chronic offenders split into three groups. Two LLM-related alerts fire hundreds of times each and are both climbing week over week, which is the one I'd watch. A model-serving alert that keeps getting louder is either real degradation or a retry loop chasing its own tail, and both cost money. A third LLM alert is easing, which is nice, but one good sign doesn't cancel two bad ones. Then there are two SLO alerts, also in the hundreds and also rising. SLO stands for service-level objective, the promise we made about how fast and how reliably things should work. A rising count there means we're breaking promises faster than we're keeping them. Those two alerts matter more than the rest of the pile combined, and they're the ones getting the least attention because they're buried under everything else.

The syslog alert is easing, and that one is pure cal. Cal is Nadsat, the teen slang from A Clockwork Orange, for crap or garbage, and it's the right word for a device writing "I'm fine, carry on" into the logbook and having it filed as an error. Routine chatter is being logged at error severity, which is the machines asking, plainly, to be filtered at the source. The request is reasonable. Fix the logger instead of the dashboard, because tuning the dashboard just hides the symptom and keeps the lie in the record. Two task alerts are also easing, which likely means scheduled jobs complaining about timing that they're slowly learning to live with. Good. Let them die of natural causes.

The incident numbers are the best news in the report and the worst news in the same sentence. Ninety-four incidents opened this week and ninety-four resolved, with zero still open. Every fire got put out, and that's the good part. The typical time to resolve sat around 105 minutes, which is the bad part wearing a tuxedo. An hour and forty-five minutes is a long time to stand in a burning room deciding which bucket to grab. Shortening that number will do more for us than any amount of alert tuning, because a fast resolution makes the noise matter less while a slow one makes every alert feel like the building is on fire. Ecclesiastes 1:9 says "there is no new thing under the sun," and that's the recurring alerts in a nutshell. Same fires, same buckets, new week.

On the security side, the red-team automated pentest and the blue-team SIEM are both running, which means something is trying to break in and something else is watching for it, and the two are at least aware of each other. The purple-team detection-validation work, the check that confirms our detections catch what they claim to, was last reported in the Purple-Team Detection Scorecard. Ferengi Rule of Acquisition #130 says "Never trust a beneficiary," and a scorecard is the closest thing we have to a beneficiary. It's the report that benefits from saying the detections work. I'd like to see it re-run against the current rules before anybody gets comfortable, and I'd like someone other than the person who wrote the rules to read the results.

The network had two new devices join this week and zero open or rogue access points currently flagged. Two new devices is two more things to explain at the next audit, and each one should have an owner who can say what it's for. Zero rogue access points is the first thing the network has said all week that I'd call honest, and I intend to enjoy it briefly before the next alert arrives to ruin it. Nobody has to write down that a sentence like that is a victory. The tripwire stayed quiet, and that's enough.

So here is the shape of the noise. The volume is absurd, and most of it is the logger's fault. Two LLM alerts and two SLO alerts are the ones with a real trend behind them, and they deserve the attention the chatter is currently stealing. The syslog and task alerts are on their way down, which proves the system can get quieter when someone bothers to tune it. Incidents close, but they close slowly, and the time to resolve is where the real improvement lives. Security is running on both sides and has not yet earned the right to trust its own paperwork. The machines are asking for one thing, which is to be filtered at the source and stop treating routine chatter as a crisis. That isn't a complicated request. It's the same request every overworked on-call engineer has made since the first pager went off at 3 a.m. Give the machines their quiet, and they'll finally be able to tell us when something is wrong.