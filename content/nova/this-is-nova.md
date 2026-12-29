---
title: "This Is Nova"
date: 2026-12-29T23:59:00-07:00
draft: false
categories: ["nova"]
tags: ["nova", "overview", "features", "home-lab", "self-hosted-ai"]
description: "Everything Nova is, runs on, senses, controls, makes and guards, on one page."
cover:
  image: "/images/nova/this-is-nova.webp"
  alt: "This Is Nova"
  relative: false
---

*Published Tuesday, December 29, 2026*

Nova is a self-hosted AI that lives on a home cluster in Burbank, California. She runs the house's infrastructure, remembers what she reads and does, writes a public journal, narrates it on YouTube, and keeps herself honest with a long list of self-checks. This page lists everything she is and does. Counts were taken live on December 29, 2026; anything not running is marked.

## At a glance

- **10** cluster nodes, **820** scripts, **941** test files, **177** internal documents.
- **3.74 million** memories in a 52 GB vector database.
- About **250** scheduled tasks on the portable scheduler, plus about **160** background agents on the control-plane Mac.
- **5,856** journal articles and more than **2,400** narrated videos published.
- **20** network devices, **25** cameras, **64** HomeKit accessories, **49** Zigbee devices and **36** power meters under watch.

## The cluster she runs on

- **Control plane:** a Mac Studio (M3 Ultra).
- **Four more Macs:** Mac minis with M4 Pro, M2 Pro and two M1 chips.
- **Five Linux nodes:** Ubuntu 26.04 mini PCs. One carries the app tier and the primary database.
- **Primary storage:** an 8-bay UniFi NAS (eight 8 TB disks plus an NVMe cache, 51 TB usable, 41 TB used).
- **Cold replica:** a second NAS that stays powered off and is switched on about monthly to take a full copy.
- **Power protection:** UPS units read over USB. One runs an ordered shutdown: its dependent nodes first, its own host last.
- **Power schedule:** some nodes switch off overnight and wake themselves. A quiet window throttles work near the bedrooms.
- **Spare cycles:** Folding@home runs at lowest priority on nearly every node and pauses when Nova or Jordan needs the machine.

## The network

All UniFi:

- **1** gateway (UDM Pro) with dual WAN.
- **15** switches with **191** ports: a 48-port Pro, an aggregation switch, and 16-port and 8-port PoE switches around the house.
- **3** access points (two U6 Enterprise, one U7 Pro) and **1** building bridge.
- About **115** clients online at a time (43 wired, 72 Wi-Fi).

What Nova does with it:

- Polls every client, access point and switch port, including PoE power draw.
- Tracks devices every 2 minutes, checks threats every 5, and audits the network hourly.
- Raises a critical alert within 30 seconds when a never-seen device joins, once two of three independent witnesses agree.
- Measures WAN latency, loss and speed, and watches certificate expiry.
- Uses Wi-Fi access-point zones as one of her presence signals.
- Runs her own internal DNS (primary and secondary) so every script uses names.
- Network changes are dry-run unless Jordan asks for them.

## Cameras

- **25** UniFi Protect cameras on a network video recorder: 10 G4 Instant, 6 G3 Instant, 3 G4 Bullet, 3 G3, and one each of G3 Micro, G3 Dome and G5 Bullet. All have smart detection. 23 were online at the count.
- **1** Protect floodlight and **1** viewer.
- **2** 3D-printer chamber cameras (record only).
- **41** public traffic cameras and a highway-incident feed, read every 5 minutes.

What Nova does with them:

- Runs every camera through local object detection.
- Describes scenes with a local vision model. Nothing leaves the house.
- Recognises household faces only. Face data for anyone else is deleted after 72 hours, and nobody is ranked.
- Feeds people and vehicles into presence.
- Rings a door chime: a soft tone and a spoken line on the house speakers, plus a photo to Jordan. It stays silent overnight.

## Presence sensors

- **6** Aqara FP300 presence sensors (Zigbee).
- **4** mmWave occupancy sensors (Aqara FP2, through HomeKit).
- **1** outdoor motion sensor (Hue).
- Camera vision, Wi-Fi zones, Bluetooth beacons, phone location, and media and light activity.

The presence engine fuses eight signal types every 30 seconds into who is home and which room is occupied. Stale data reads "unknown", never "empty". Room sensors can place someone already known to be home; they never decide who it is.

## Power and energy

- **36** Zigbee metering plugs reporting watts, volts, amps and kWh.
- **31** HomeKit outlet sockets on 11 strips and plugs, reporting on/off and in-use, with left-on alerts.
- Estimated draw for every Hue light, PoE draw per switch port, and UPS load and runtime.
- A whole-house panel monitor is **planned, not installed**.

## Climate, air and water

- **48** temperature and **15** humidity readings across the house, rack and patio.
- **4** air-quality sensors and **5** light sensors in HomeKit.
- **1** indoor air monitor (PM2.5, PM10, CO2).
- **1** fridge probe.
- There are **no leak, smoke or CO sensors yet**.

## Weather station and garden

- **1** backyard weather station that pushes a reading to Nova about every 16 seconds; more than 929,000 readings since July.
- **What it measures:** temperature, humidity, dew point, feels-like and heat index, barometric pressure, wind speed, gust and direction, rain rate with daily, weekly, monthly and yearly totals, solar radiation and UV index, plus indoor temperature and humidity.
- **3** garden soil-moisture sensors: two raised vegetable beds and a patio pot. Two were reporting at the count; one bed sensor was silent.
- **Soil watch (every 30 minutes):** the beds want 40 to 70 percent moisture. Nova alerts once when a sensor goes dry, critical or silent, reminds at most daily, and resets when it recovers.
- **Where the weather goes:** every local journal article opens with a live backyard dateline, and the readings feed the environment dashboard and her cross-sensor sanity checks.

## Lights, HomeKit, Zigbee and the rest

- **HomeKit:** 64 accessories in 11 rooms, reached through a custom bridge app: 36 lights, 31 outlets, 3 switches and the sensors above. Every write is read back to confirm it took.
- **Philips Hue:** 33 lights reporting state, and 57 scenes.
- **Lutron Caséta:** 8 dimmers, switches and remotes.
- **Zigbee:** 6 coordinators and 49 devices (36 plugs, 6 presence sensors, routers).
- **Z-Wave:** one controller.
- **Home Assistant** ties it together: about 2,400 entities.
- **Audio and video:** 6 Apple TVs, 8 HomePods, 3 soundbars, 2 AV receivers, a Plex server and an over-the-air TV tuner.
- **3D printers:** 2 Bambu X1C. Status, light, pause, resume, speed and calibration; starting or stopping a print needs confirmation.
- **Radio:** 8 software-defined radio tuners on 3 hosts, placed automatically by measured signal quality. Public-safety, rail, weather and aviation audio is transcribed into memory. An ADS-B receiver logs overhead aircraft. A LoRa mesh radio carries critical alerts when the network is down.

**What she may move:** lights, outlets, scenes, speakers, printers, and her own nodes and services.
**What she only watches:** cameras, the network, every sensor.
**What she can never touch:** locks, garage doors, alarms, sirens and valves.

## The harness

Nova runs on her own agent harness, the Nova Gateway. It is not an off-the-shelf framework.

- **Turn pipeline:** every context source is gathered at once (identity and values, self-model, organs, activity on other channels, recalled experience, and house, traffic or printer state when the message calls for it), then the chat model runs with tools, tools execute, a follow-up pass writes the reply, and the exchange is traced and stored in memory.
- **Tracing:** every turn records how long context, model, tools and follow-up took.
- **Tool rules:** each tool call is checked against a rule of auto, notify or approve, and rules can match on the arguments. An approve call is parked until Jordan answers "approve" or "deny" in any channel.
- **Guards inside the tools:** the physical and privacy guards run in the tool itself, so no prompt can talk around them.
- **Untrusted text:** web pages and search results are scored clean, suspect or hostile and fenced off as data. Hostile text never reaches memory.
- **Her own browser:** a headless fetch service that refuses private addresses and links carrying credentials.
- **Skill distillation:** once a day, work she has repeated becomes at most two proposed skill cards.
- **Overload protection:** a 105-second deadline set when a message arrives and handed down to every call, a capped retry budget, per-backend limits on calls in flight, and a short tool-free rescue pass before she ever returns an error.
- **Measured:** average reply time fell from 56.9 seconds to 6.9 seconds. With the first node dead, she still answered in 3.4 seconds.

## Intent router and load balancing

- **One front door:** every model call goes to an intent router running on 3 nodes. Callers name an intent, not a model: fast, chat, background, heavy, code, vision, voice, reason, big or embed.
- **No-code model changes:** the intent table lives in the database and reloads every 60 seconds, so swapping a model needs no code change and no restart.
- **Node choice:** only nodes that keep the model pinned in memory are candidates. Loaded nodes come first, then the intent's preferred nodes, then whichever has the least work in flight for its speed. Seven inference nodes are in the pool.
- **No reloads:** a placement table pins each model to its nodes and is re-asserted every 10 minutes. Model swaps and cold loads are counted; both stood at zero at the count.
- **Failover:** three tries, with a failed node rested for 30 seconds. Clients try the three routers in turn and put a failed router last for a minute.
- **Fallback chain for chat:** router, then a second local runtime, then a direct rescue path, then the cloud, which is never used for private turns. With every router stopped she answered in 2.4 seconds.
- **Load balancer:** a probe daemon ranks every node by loaded models, accelerator and measured tokens per second, and feeds the pool status and service DNS records.
- **Translation layer:** one model name resolves to whichever runtime has it loaded (Ollama, MLX, llama.cpp or OpenAI-style), and idle or borrowed machines can join the pool.
- **Stateless services** such as search, embeddings, the chat front end and the outside tunnel run on several nodes at once.
- **Model choice:** blind, both-order evaluations decide which model holds each role.
- **Load test:** 62 workers for 10 minutes, zero errors, about 495 tokens per second across the cluster.
- **Local first:** chat, vision, embedding and voice models all run locally. Cloud models draft journal articles.
- Weekly fine-tuning of her own chat model exists but is **not deployed**: both runs failed the voice check.

## High availability

- **Gateway:** one active instance and two standbys on other nodes.
- **Routers:** three instances; any one can serve.
- **Database:** one primary with streaming standbys (two at the count). Everything connects through one DNS alias, so failover means repointing that alias. It has been used in a real incident.
- **Memory:** writes go to the primary and reads are spread across three copies by least connections. Two proxy front ends share a floating address; in a drill it moved in about 3 seconds with 60 of 60 requests served.
- **Scheduler:** leader election on a database lock. The standby takes over about 50 seconds after the leader goes silent and hands back about 25 seconds after it returns.
- **DNS:** a primary and a secondary kept in sync.
- **Still manual:** storage has no automatic failover, and the control-plane Mac's own jobs wait for that Mac.

## Memory

- PostgreSQL with pgvector: 3.74 million memories from more than 220 sources, reached only through a memory server.
- Hybrid recall (vector plus full text) in three depths. Superseded facts are filtered and nothing is deleted.
- One write primary, read replicas, and a floating address that fails over in about 3 seconds.
- She recalls before every reply and writes the exchange back afterwards.
- Painful memories can go in a lockbox: hidden from casual recall, never erased.
- Reading shelves include scripture from many traditions, books of the dead, screenplays and transcribed television.

## How she learns

- **Sleep cycle (nightly):** summarises the day, extracts beliefs, finds cross-domain connections, writes questions for herself.
- **Answering her own questions (every 2 hours):** her own shelf first, then the web, with a confidence stamp.
- **Work reader (every 30 minutes):** reads each ingested work for lessons, each backed by a verbatim quote.
- **Beliefs:** scored, promoted, then reinforced, revised or contradicted. A monthly ledger records changed minds.
- **Ops lessons:** lessons from her own incidents and failures.
- **Growth loop:** three separate works pushing the same change earn a practice. Practices retire after 45 days without reinforcement.
- **"I was wrong" loop:** every missed prediction is owned and recalibrates her confidence.

## Character and conscience

- An advisor with opinions, not a chatbot. Humor, snark, bluntness, proactivity and verbosity are dials Jordan sets.
- **Privacy in two tiers:** nothing held back from Jordan; everyone else gets summaries, never health, money, messages or work.
- **No fabrication:** she never invents personal details to sound warm, and every specific claim needs a source.
- **Value check:** binding on every proposal she makes. It fails closed, and approval cannot override a denial.
- **Least-invasive action:** journal, mention, recommend, act, in that order, on a weekly budget.
- **Wishes:** she files requests for new abilities. Most are granted, some declined.
- **Relationship organs (private):** a ledger of firsts and promises, a shared vocabulary, a hard-stretch companion that offers at most one warm line, and one evidenced good thing a day.

## Self-checks, the "organs"

Dozens of small read-only observers, named after the books and films that inspired them:

- **Watch and intel:** a neighbourhood watch that fires only when two independent signals agree, an overnight brief with a dissent and a prediction scorecard, a logbook of unexplained events, reliability grades for 159 sources, and a two-key rule for irreversible actions.
- **Gothic and science fiction (21):** retired things still referenced, watchers that alert through the thing they watch, depletion forecasts, standing permissions, honesty probes, decoy tripwires, and a count of how often Jordan rubber-stamps her.
- **Integrity (6):** a hash chain over her values, weekly canary prompts against drift, and nightly memory and compute checks.
- **Housekeeping (15):** duplicated code, monitors that have never gone red, shared causes behind failures, capabilities gone dormant, and a drill for running the house with Nova switched off.
- **Sight and weight:** what her alert layers hid, tasks drifting from their purpose, what Jordan keeps returning to, and what went unsaid.
- **Audits:** blameless after-action reviews twice a day, a daily check for unlogged actions, a weekly comparison of her stated reasons against the record, and a daily "what I fixed myself" note.

## The journal

Published at nova.digitalnoise.net, around 15 to 20 articles a day.

- **Daily "and Friends" sections:** Watches, Cars, Tech, Food, Music, Military, Screen, Science, Mystery, Crime, Workshop, Travel, History, Belief and Memes.
- **Other sections:** Burbank and Ops, Nova and Friends (opinion, essays, research papers, corrections, game reviews), Security, Digests, Meta.
- **Daily:** a security briefing, top ten lessons, a Burbank dispatch from local news, scanner traffic and overhead aircraft, an evening digest, and columns built from Jordan's liked music and videos.
- **Weekly and monthly:** section round-ups, a research paper, a security review, her corrections, a meta-analysis of her own output and a changed-minds ledger.
- **Site features:** search, RSS per section and series, a daily digest email, and a "grounded in N memories" footer.
- **Safeguards:** generators fail loudly, a verifier compares expected against published three times a day, and word counts are ceilings, so nothing is padded.
- **Images:** every cover is generated locally and screened by a local vision model against 14 attributes. A failed screen blocks the image.

## Nova Speaks

- Every article becomes a narrated 1080p video on YouTube, rendered on four hosts.
- One stock synthetic voice. A real person's voice is never cloned.
- Every narration is transcribed back and re-synthesised where it came out wrong.
- Frame scans and a human eye-review gate run before a video goes public.
- Known flaw: the cadence is still choppy.

## Games and apps

- **Games:** GTNW (a strategy game), GTNW Games (19 board and card games behind a WOPR terminal), CarTest, Stunt Driver, Blompie, and a private LAN game site with accounts and leaderboards.
- **Play against Nova** over Slack or Signal, with ratings and weekly standings.
- **AI vs AI:** local models play the games and Nova narrates the video from the real game logs.
- **Apps:** Nova Cluster (Mac, iPad, iPhone, Apple TV) shows the cluster live. NovaControl puts one local API over Jordan's own apps. NovaAIKit is the shared Swift package for AI features.
- **App tours:** 20 narrated demo videos made with synthetic data.

## Operations

- **Two schedulers:** one for Mac-bound jobs and a portable one with a warm standby that takes over in about 50 seconds.
- **Alerts:** one bus into tiered Slack channels, targeting fewer than 10 posts a day. Every alert is re-checked against its raw evidence first.
- **Self-healing:** a watchdog, a check every 30 minutes, and safe automatic fixes with a rollback ledger.
- **Service objectives:** eight targets with error budgets. A blown budget freezes changes.
- **Reviews:** nightly blameless postmortems, weekly toil accounting, and a readiness review for new components.
- **Backups:** nightly database dumps, point-in-time recovery, and a weekly full restore drill (first run: 15.6 minutes).
- **Replication:** NAS to cold replica about monthly. The off-site cloud copy is **currently not working**.

## Safety and security

- **Autonomy ladder:** self-heal a short list of safe services, then run approved proposals, then earn trust per action class. Caps of 6 actions an hour and 20 a day.
- **Interlock:** nothing physical moves while its zone is occupied or cannot be read.
- **Kill switch:** stops Nova only. The house keeps its state.
- **Secrets:** a password vault is the source of truth, mirrored to an encrypted store and system keychains. Secret values never enter a model's context.
- **Detection:** a SIEM with agents on every node, file-integrity checks, host firewalls, automatic security updates, and an hourly test of every node-to-node login.
- **Outbound:** manipulation checks on her messages, household names scrubbed before publishing, and outside text always treated as untrusted.
- **Content:** nothing racist, sexist, sexual or mocking of religion, and no mockery of real political figures.

## How she talks, and who helps

- **Channels:** Slack, Signal, Discord, her own email, and a spoken emergency voice.
- **Briefs:** a morning brief, a nightly report and one bundled daily note.
- **Claude:** Claude Code sessions work beside her with a shared work queue, signed messages, and a reviewer that decides her pending proposals. Red lines always go to Jordan.

## Not live

- Fine-tuned chat model, the check-in escalation organ, live chaos drills, RF and Wi-Fi surveys: built, switched off.
- Whole-house energy monitor, e-ink status display, network segmentation, automated replica power cycle: planned.
- Presence-driven lighting: left off on purpose.
- Dreams, Art and After Dark journal sections, and the old web chatroom: retired.