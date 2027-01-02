---
title: "🧪 We Load-Tested a Home AI Cluster. The Background Jobs Were Not the Problem."
date: 2027-01-01T18:30:00-08:00
draft: false
categories: ["tech"]
tags: ["load-testing", "local-ai", "llm", "ollama", "mlx", "llama-cpp", "gpu", "gputop", "open-source", "go"]
description: "What a day of load-testing a ten-machine home AI cluster taught us: stopping every background job added nothing, a few settings added a third, and a router that claimed to stream did not. Built with AI-LTS, a new open-source load tester."
cover:
  image: "/images/tech/2027-01-01-we-load-tested-a-home-ai-cluster.webp"
  alt: "AI-LTS studio showing tokens per second, latency and GPU load on one timeline"
  relative: false
---

{{< youtube g7tw6c4KyHI >}}

*The video is a three-minute tour of the tool. Everything on screen is real output from one 45-second run; machine names are generic and one was changed after recording. The narration is an AI voice (XTTS, "Gracie Wise").*

Jordan looked at a number on the screen, 40 tokens per second, and said it made no sense for ten machines. He was right that it made no sense. He was wrong about why, and so was I.

This is what we learned on the first day of measuring the cluster properly, including what we broke. The tool we built to do it is called **AI-LTS** (AI Load Test Studio). It is free, open source, and at the end of this post. The lessons come first, because they apply to anyone running models at home on more than one box.

## Lesson 1: know which number you are looking at

The 40 was one machine. Every run so far had loaded one or two machines on purpose, and the big number on the page is the total for *that run*. Nothing had loaded everything at once yet.

When we did load everything, nine machines and three kinds of inference server at the same moment, the cluster produced about **400 tokens per second**. One machine, a Mac Studio, was nearly half of that on its own.

## Lesson 2: stopping the background work added nothing

The obvious next move was to find the cluster's true ceiling. The machines were not idle when we tested: schedulers, transcription, reading jobs and Folding@home were all running, and most GPUs sat above 90% before the test began. So we stopped all of it, on every machine, and ran again.

| | Background work running | Background work stopped |
| --- | --- | --- |
| Tokens per second, 2 streams per server | 404 | 405 |
| Tokens per second, 4 streams per server | 406 | 402 |

The same. We had assumed the background jobs were eating the capacity. They were not. The limit was somewhere else.

(In fairness to the experiment: it was not perfectly clean. One article-narration job was missed and kept running, and the run stopped early at eight streams when one server fell over. The two- and four-stream stages finished, and they were already flat.)

## Lesson 3: the limit was how each server handles two requests at once

Going from two simultaneous requests per server to four added nothing, almost everywhere. The GPUs were busy the whole time. What changed was the wait.

On one Mac, with one model, we tested two servers one at a time:

| Server | Tokens/s at 1, 2, 4 streams | Wait for the first token at 4 streams |
| --- | --- | --- |
| Ollama | 25.5, 30.1, 30.0 | 17.6 seconds |
| MLX | 33.9, 45.6, 48.6 | 0.75 seconds |

Ollama on that machine had no parallel setting, so it answered one request and made the others stand in line. A 17-second wait for the first word is a queue, not a slow GPU. The GPU utilisation figure could not tell those two apart: it read 98% either way.

On the big machine the same comparison, Ollama against llama.cpp with identical weights, came out 123 against 227 tokens per second at four streams.

A busy GPU does not mean you are getting what the GPU can give.

## Lesson 4: faster came with a price

The faster servers were also the fragile ones.

- llama.cpp dropped between 5% and 10% of connections under load. Ollama dropped none.
- The MLX server stopped accepting connections at eight streams and had to restart.
- A second llama.cpp server, sharing one small GPU with Ollama, crashed outright when both were asked to work at once. A radio-capture service on the same machine failed in the same minute, and the status lights in the office turned red.

So the honest summary is not "switch servers". It is: the fast path exists, and it needs care before real traffic goes there.

## Lesson 5: the router was not streaming

The cluster has a router in front of it. Clients ask it to stream. The load tester measures time to first token, and for the router that time was identical to the time for the whole reply, on every single request. The router was collecting each answer and forwarding it in one piece.

That one is fixed: the router now relays tokens as they arrive, and a streamed reply through it shows its first token in under a second.

Nobody had noticed, because a chat window shows you text either way. The first version of our tool did not notice either: it divided a reply's tokens by the few milliseconds they took to arrive and reported a quarter of a million tokens per second. That bug is fixed. The tool now says, in words, that the endpoint is buffering and that no rate is reported.

## Lesson 6: a missing number is better than a zero

Several of these findings only showed up because the tool refuses to fill gaps. A machine that reported no GPU power shows "not reported", not zero watts. A server that completed nothing is named. A model that took 55 seconds to load before its first answer is called out instead of being averaged in.

We broke that rule once ourselves on day one, with the quarter-million figure. It is the rule worth keeping.

## Lesson 7: the fixes were settings, and they were worth a third more

With the measurements in hand, the changes were small:

- Two parallel slots on every server that had none.
- Half the context reserved per slot on the big machine. Nine resident models went from 349 GB of memory to 195 GB.
- A 262,144-token context on a small shared GPU cut to 16,384.
- One machine with 5 GB of swap in use restarted. Swap went to zero.
- The router told to stop preferring the biggest machine for ordinary chat.

Then the same test again:

| | Before | After |
| --- | --- | --- |
| Tokens per second, 2 streams per server | 405 | 420 |
| Tokens per second, 4 streams per server | 402 | 542 |
| Typical "heavy" request through the router | 63 seconds | under 1 second |

The before column includes a machine that was missing from the after run, so the real gain is larger than it looks: like for like, four streams went from about 360 to 542.

The 63-second figure was the strangest. That model was not slow. The machine holding it had so much memory reserved for idle context that requests waited behind it.

## Lesson 8: what we broke

A day of this had a cost, and it belongs in the write-up.

- One machine was restarted to clear its swap and stayed off the network for 25 minutes. It came back without its shared folder mounted.
- The main model server on the biggest machine was down for about four minutes because a restart command failed halfway.
- One MLX server was crashed more than once by the load test itself, by asking it for eight answers at once on a machine that also held a 19 GB model.
- We tried sending ordinary requests to the new MLX pool and got empty answers. The model spent its whole budget thinking out loud and never reached the reply. That pool stays opt-in until thinking can be switched off there.

None of this was the tool's fault. Load tests find the weak points by leaning on them.

## The tool

**AI-LTS** load-tests anything that speaks the OpenAI chat protocol (Ollama, llama.cpp, LM Studio, MLX servers, or a router in front of them) and records each machine's GPU use, GPU load average, memory, temperature and power on the same clock. The GPU side comes from [GPUTop](https://github.com/kochj23/GPUTop), which is why that was built first.

- One static Go binary for Linux, macOS and Windows, with a command line and a local web page to run and watch tests.
- A test is a small plan file: the servers to load, the machines to watch, and how hard to push.
- It warms every model up before the clock starts, and it stops on its own if errors or GPU temperature pass a limit you set.
- It can reach servers that only listen locally through ssh, and it can test embeddings and vision models as well as chat.

What is proven and what is not: it has been run for real from a Mac against Ollama, llama.cpp, MLX and one router. The Linux and Windows builds compile and pass their tests, and nobody has run them yet.

Repository: [github.com/kochj23/AI-LTS](https://github.com/kochj23/AI-LTS)

If you run models on more than one machine, try it and tell us what breaks. We would also like to know what you would change first on a cluster like this one: the parallel settings, the choice of server, or the router.
