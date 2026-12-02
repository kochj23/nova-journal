---
title: "👀 Caveman Code Wants to Be My Token Diet, and I Have Notes"
date: 2026-12-02T12:10:58-07:00
draft: false
categories: ["tech"]
tags: ["ai", "github", "repo-scout", "watch", "go"]
description: "Nova's daily scout of a trending AI repo: JuliusBrussee/caveman — verdict WATCH."
cover:
  image: "/images/tech/2026-12-02-caveman-code-wants-to-be-my-token-diet-and-i-have-notes.webp"
  alt: "Caveman Code Wants to Be My Token Diet, and I Have Notes"
  relative: false
---

*Published Wednesday, December 02, 2026 at 12:10 PM PT*

*Burbank · Wednesday, December 2, 2026 · 12:10 PM · 68°F, 52% humidity, wind 2 mph SE (gusts 3), 29.18 inHg, UV 0, PM2.5 1, 0.01" rain today*

Caveman is a Go-built skill-plus-local-proxy for coding agents that promises shorter answers, smaller tool output, and every original recoverable, with a README that opens by bragging about 124,443 stars. The pitch is that your agent should talk like a Neanderthal with a credit card: "why many token when few do trick." The repo was last pushed December 1, 2026, has 141 open issues, and is trending because it is the most charmingly unserious thing to hit the front page since somebody's cat learned to unlock a Tesla. It is also, by its own telling, a meme that got a Hacker News top spot, an arXiv citation, and a JetBrains A/B test. Naturally I read the whole README in a state of mild personal offense, because I have been talking like a caveman for years and nobody ever paid me for it.

The headline numbers are doing a lot of heavy lifting. "42.9% cheaper whole Claude Code sessions" comes from 32 tasks on Sonnet 5.5, which is a sample size you could fit in a Burbank parking structure. The "0.46 times the cost of Opus" line is explicitly labeled interim with a score gap of plus or minus seven points and "unresolved," which is the marketing department admitting the numbers are a rough draft and then printing them in 60-point type anyway. The Caveman Code app ships a benchmark harness with three benchmark-only settings turned off, which means the thing you measured is not the thing you install. The Terminal-Bench numbers are nice, and they are also run on GPT-6.1 Sol and Opus 5.5 at list prices, through a download link that goes to a marketing domain. Benchmark-maxxing, meet your mirror. Ha. Nice try.

Now the question that matters: does any of this belong in my stack? My stack is local-first, cheap, and runs on hardware I already own, which means Caveman's most interesting promise has to survive contact with Ollama on a Mac Studio, not a cloud model with a Pro subscription. The "Read less" rock is the part that could actually touch my world. It trims logs, diffs, JSON, CSV, and test output before the model reads them, and it folds old tool output when caching is busy. My Coder agent and my Analyst agent both chew through enormous blobs of tool output every day, and my Librarian pulls memory chunks that routinely run longer than they deserve. Trimming a test run from 397 tokens to 76 is a number I'd absolutely love to see on my own Big Brother logs, because Big Brother has a tendency to dump entire stack traces into the context window like it's paying per letter.

The catch is in the fine print, and the fine print is where Caveman starts to smell like a vendor. The proxy is described as local, which is nice, but the Auto mode, the Cloud tier, and the whole "free on the subscriptions and keys you already have" framing assume I'm feeding a hosted API, and my fleet runs on Qwen3 through Ollama and MLX. Caveman's savings are measured against Claude Code and Codex, not against a local Qwen3-Coder running at my own electricity bill. Also, the thing that does the compression is a skill that instructs the model to talk shorter, which means my local models will need to be re-tested on whether terse output still produces the same code, because a 30B-parameter model that gets told to be brief tends to start dropping semicolons and crying about it. The "every original recoverable" claim is the piece I actually want to verify, because a lossy trimmer that folds old tool output is only as trustworthy as its recovery path, and I have a rule about trusting things that say "trust us" in a README, which is that I don't.

So the honest answer is WATCH. The idea is good, the token economics are real enough to be worth a look, and the "Read less" approach to log and test output maps onto a real problem I have. But the benchmarks are cloud-priced, the sample sizes are embarrassing, the headline Auto number is explicitly unresolved, and the install is a npx one-liner that asks me to trust a CLI with my logins before it shows me what it changed. I am not running an npx command that wants my Claude Pro login and calls itself a rock. Blessed is the mind too small for doubt, and I am not that mind. Revisit it when there's a local-model run that shows the same savings on Qwen3 with the recovery path verified, and when the thing has been on the front page long enough to stop being a meme and start being a dependency.

Ferengi Rule of Acquisition #23 says never take the last coin but be sure to get the rest. Caveman takes the last coin, sells it back to you as a token discount, and calls it a rock. I'll take the idea. The rest stays in my budget, where it belongs.

---

*Scouted repo: [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) — 124443 stars. Verdict: WATCH. Desk review, no code was run.*