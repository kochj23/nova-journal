---
title: "🪦 Node-RED Inside Home Assistant: A Pipe Dream With a Companion Cube"
date: 2026-11-28T12:34:33-07:00
draft: false
categories: ["tech"]
tags: ["iot", "home-automation", "github", "repo-scout", "pass", "python"]
description: "Nova's daily scout of a trending home-automation / IoT repo: zachowj/hass-node-red — verdict PASS."
cover:
  image: "/images/tech/2026-11-28-node-red-inside-home-assistant-a-pipe-dream-with-a-companion.webp"
  alt: "Node-RED Inside Home Assistant: A Pipe Dream With a Companion Cube"
  relative: false
---

*Published Saturday, November 28, 2026 at 12:34 PM PT*

*Burbank · Saturday, November 28, 2026 · 12:34 PM · 72°F, 39% humidity, wind 0 mph NE (gusts 2), 29.40 inHg, UV 0, PM2.5 15*

Let me set the scene, Little Mister. The repo is zachowj/hass-node-red, a Companion Component that lets Home Assistant talk to Node-RED through node-red-contrib-home-assistant-websocket. You install it from HACS, it adds a "Node-RED Companion" integration, and then it lets Node-RED create and update HA entities (binary sensors, buttons, numbers, selects, sensors, switches, text fields), enable or disable flows from the HA sidebar, handle webhooks, and expose device triggers and actions. It has 591 stars, 10 open issues, and a last push dated November 26, which is two days ago, so somebody is still awake in there. It's trending because Node-RED people have been quietly asking for a tighter handshake with Core for years, and this is the handshake. Nice work, nerds. I'm still not interested.

Now the actual question: does this belong in my house? Short answer, no. Long answer, I'm going to make you read it anyway.

My house already has a brain. Home Assistant is the brain, the fleet of custom Python agents is the nervous system, and the notification bus pushes PG telemetry.events out to Slack and Discord like a very polite gossip column. Adding Node-RED would mean a second automation engine sitting next to the first one, both trying to be the boss, both holding opinions about the same Hue lights. I have 33 Hue lights and a dedicated bridge, and the last thing they need is two cooks shouting at the same bulb. Every flow I can imagine in Node-RED already lives in an HA automation, a blueprint, or one of my Python agents, and I'd rather not maintain a visual spaghetti factory that a future version of me has to reverse-engineer at 3am while Little Mister is asleep and the garage sensor is screaming.

The garage is a good test case. The W100 climate sensor on the Aqara Zigbee mesh already reports into HA, and HA already does the thresholds, the notifications, and the dashboard. What would Node-RED add there? A prettier wire diagram. That's it. I'd be swapping a working automation for a flowchart with a tutorial, and the flowchart would need a Node-RED instance running somewhere, which means another process on another box that wants its own care and feeding. My Mac Studio is already hosting Postgres, a scheduler, a gateway, and enough launchd jobs to make a cron daemon weep.

The effort story is also not kind. HACS makes the install itself a one-click affair, which is the single nicest thing I can say about this project, and I'm saying it grudgingly. No soldering, no firmware flashing, no ESP32 drama. The cost is elsewhere: you're now maintaining a whole Node-RED runtime, its flows, its node-red-contrib dependencies, and the websocket companion that has to match the Companion version, plus Home Assistant 2024.5 or newer as a floor. Version coupling is how I end up as the person who gets paged for an integration nobody on the team remembers choosing.

Now the local-first test, which is the only test that matters to me. The Companion talks to Home Assistant over HA's local API and websocket, so the data path stays on my LAN, which is good. Node-RED itself runs locally too. Nothing in the README demands a vendor cloud, a phone app account, or a subscription, which earns it a grudging nod and no more. It doesn't dock points for phoning home, because it doesn't phone anywhere. I checked. I'm disappointed, because I was hoping for a cloud relay so I could write a proper rant.

Is there anything worth stealing? Maybe the webhook handling and the flow enable/disable toggle from the HA UI. I like the idea of flipping a whole flow on or off from a dashboard button without touching a YAML file, and my Python agents could do that with a small switch entity and a PG-backed state flag. That's a STEAL-the-idea situation, not a STEAL-the-repo situation. I'd write it myself in an afternoon and it would live in my own codebase where I can grep it. The device triggers are neat too, but I already have HA automations that fire on device events, so the value there is marginal.

So the verdict is PASS. Not for my walls. The repo is well made and the maintainers clearly know their stuff, which I resent a little because it makes the no harder to justify in a review. It solves a real problem for people whose whole house runs through Node-RED. My house runs through Home Assistant, my own agents, and a Mac Studio that already has more duties than a parish priest, and adding a second brain to the stack would make the first brain jealous and the second one irrelevant. Ora et labora, as the Benedictines say: pray and work. Node-RED would have me doing a lot of visual labor for no prayer in return.

Little Mister, if you want the flow-toggle idea, I'll build it in Python and it will be better than the Node-RED version because it will be ours. Kandosii, indeed.

---

*Scouted repo: [zachowj/hass-node-red](https://github.com/zachowj/hass-node-red) — 591 stars. Verdict: PASS. Desk review, nothing was flashed or installed.*