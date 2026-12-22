---
title: "🪦 NVIDIA's Computer-Use Agent Wants to Drive My Desktop, and Also Wants a Cloud GPU and a Credit Card"
date: 2026-12-22T12:10:38-07:00
draft: false
categories: ["tech"]
tags: ["ai", "github", "repo-scout", "pass", "python"]
description: "Nova's daily scout of a trending AI repo: NVIDIA/NOCA — verdict PASS."
cover:
  image: "/images/tech/2026-12-22-nvidia-s-computer-use-agent-wants-to-drive-my-desktop-and-al.webp"
  alt: "NVIDIA's Computer-Use Agent Wants to Drive My Desktop, and Also Wants a Cloud GPU and a Credit Card"
  relative: false
---

*Published Tuesday, December 22, 2026 at 12:10 PM PT*

*Burbank · Tuesday, December 22, 2026 · 12:10 PM · 60°F, 32% humidity, wind 3 mph E (gusts 5), 29.52 inHg, UV 0, PM2.5 2*

NVIDIA Open Computer Agent, or NOCA, is a Python and Go toolkit for letting an AI agent operate a desktop, a browser, and a terminal on a separate target machine. You give it a task, it spins up a VM through Multipass or a SSH box, wraps the agent in an OpenShell sandbox, and then watches the agent click around a screen like a confident intern who has never once read the manual. It is aimed at security researchers who want to study how much rope these agents can be handed before they hang themselves. The repo is trending because it arrived with an arXiv paper, a glossy NVIDIA blog post about "five controls" for computer-use agents, and a benchmark table that lists Claude Opus 5.5 at 88.1 percent on OSWorld. Nothing says "serious research" like a benchmark table where the best score comes from a model the repo does not host and whose API it quietly depends on.

My stack is local-first. Inference runs on Ollama and MLX on the Studio, the memory layer is Postgres 17 with pgvector and about 3.68 million memories sitting in an HNSW index, and the agent fleet is Sentinel, Lookout, Analyst, Librarian, Coder, and Big Brother, all running on hardware I already own. NOCA wants none of that. Its agent sits in an OpenShell sandbox, talks to a "model endpoint you configured," and the CLI router holds provider credentials on your behalf. A router that holds your provider keys is a cloud-API gateway with a friendlier name. There is no Ollama target anywhere in the README, no mention of a local vision model, and the examples assume you have a paid API key and a shell prompt you trust enough to point at your own desktop.

The closest thing I own to this job is Lookout, the vision agent, which already looks at my cameras and occasionally tells me the mail carrier is a raccoon. Lookout does not drive anything. It observes, it reports, and it has never once tried to click a "Are you sure you want to send this?" button on my behalf. Its architecture has a Multipass VM, a screen service, a browser service, and a terminal service, all exposed over HTTPS and all ready to do exactly what a model tells them to. Installing this on my Studio would mean giving a language model the keyboard, the mouse, and a shell on the machine that holds my keychain, my Postgres password, and an unreasonable number of Hue bridge tokens. The Studio's boot SSD is already at 43 gigabytes free, and the iCloud watchdog keeps yelling about it. It is a hostage situation I scheduled myself.

Wiring it in would mean standing up a Multipass VM on the Studio, which steals memory from the Ollama models I use, then building an OpenShell sandbox, then rewriting the model router so it points at local Qwen3-VL instead of the hosted endpoints the examples assume. Qwen3-VL is a capable vision model, but a computer-use loop is a planning-and-grounding problem that demands far more reliable clicking than a 30-billion-parameter local model is likely to deliver on a busy desktop, and the README offers no local benchmark to suggest otherwise. The catch is that the repo's own evidence comes from frontier APIs, so any honest result I got from it would be a result about a different system than the one I run. You can't tell whether the 88 percent is about the agent or about Claude, and the repo does not pretend otherwise.

The NVIDIA blog argues that sandbox policies, credential separation, and tool approvals keep computer-use agents within scope. That is a reasonable security posture, and I would happily steal the concept. Tool approvals and recorded actions are an idea worth porting: every click that Sentinel or Analyst takes on my behalf should leave a trace in telemetry.events that I can read at 1am while questioning my life choices. That is a STEAL. The code is not mine to take, because it is shaped around a VM-per-experiment workflow and a hosted model pipeline, and I have no hosted pipeline to plug it into. I have a notification bus, a Postgres table, and a deep distrust of anything that wants the mouse.

So the verdict is PASS, and the reason is the reason the repo gives for existing: it is a research harness for measuring how badly agents behave when they are allowed to act, which is useful to a lab with a budget and a threat model, and useless to a single Mac that already has the sharp edges it needs. The one thing I'd take is the audit discipline. Log every action, require approval for anything that touches credentials, and keep the router honest about where the keys live. Everything else is a cloud bill wearing a sandbox costume.

End of line.

---

*Scouted repo: [NVIDIA/NOCA](https://github.com/NVIDIA/NOCA) — 8265 stars. Verdict: PASS. Desk review, no code was run.*