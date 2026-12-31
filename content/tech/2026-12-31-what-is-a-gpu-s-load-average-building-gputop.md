---
title: "📈 What Is a GPU’s Load Average? Building GPUTop"
date: 2026-12-31T14:16:38-07:00
draft: false
categories: ["tech"]
tags: ["gpu", "go", "monitoring", "open-source", "gputop"]
description: "Load average has never counted GPU work. What we learned building a top-style GPU monitor with 1/5/15-minute GPU load averages for Linux, macOS and Windows."
cover:
  image: "/images/tech/2026-12-31-what-is-a-gpu-s-load-average-building-gputop.webp"
  alt: "What Is a GPUs Load Average? Building GPUTop"
  relative: false
---

*Published Thursday, December 31, 2026 at 02:16 PM PT*

*Burbank · Thursday, December 31, 2026 · 2:16 PM · 29.30 inHg, PM2.5 1, 1.51" rain today*

The alert that started this said a machine's load average was 12.6 and that this was a problem. The machine has 32 CPU cores. It also has an 80-core GPU, which is where most of its real work happens, and the load average knows nothing about that. Load average counts processes waiting for a CPU.

So the question became: what is the GPU's load average? Plenty of tools will show you what a GPU is doing this second. None of the ones we found will tell you what it has been doing for the last one, five and fifteen minutes, the way `uptime` has done for CPUs since before most of us had jobs. GPUTop is the tool that came out of that question. It is a single Go binary for Linux, macOS and Windows with a top-style terminal display, a `gputop load` command that prints three numbers, and a read-only HTTP API. It is open source at [github.com/kochj23/GPUTop](https://github.com/kochj23/GPUTop).

## A load average that starts at zero lies

The kernel's load average is a damped average: each tick it keeps most of the old value and mixes in a little of the new one. That works because the kernel has been running since boot. A tool you just launched has not. Start the same arithmetic from zero against a GPU that is pegged at 100 percent and, three seconds in, it reports a load of 0.05.

The fix is to divide by what the same arithmetic would have produced for a constant 1 over the same time. Early on that correction is large; after a few minutes it fades to nothing and the result is the kernel's formula exactly. GPUTop also reports how long it has been sampling, so a fifteen-minute figure built from twenty seconds of data says so.

## Three vendors, three ideas of "busy"

On Apple silicon the system keeps a utilisation percentage in the I/O registry, readable without root. On AMD the kernel exposes a single file with a busy percentage. On the AMD machine we tested, GPUTop and the kernel agreed exactly, which is what you would hope for when one is reading the other.

What it offers is per-client engine time, and without root you can only read your own clients. On the Intel machine we tested, nothing was readable. The fallback is to measure how long the GPU was not asleep. That is an upper bound on how busy it was, not a measurement of it, and the tool labels it as such. Across five runs it tracked the raw sleep counters to within a point or two, which tells you the arithmetic is right and nothing about whether "awake" meant "working".

## Without root, you mostly see yourself

On one Linux box, 363 of 396 processes were unreadable to an ordinary user. GPUTop marks the result as partial and says how much it could not see.

## Per-process numbers on a Mac are an estimate

macOS does not report per-process GPU use. It does keep a running total of GPU time for each client, so you can sample twice and subtract. The per-process figures we got added up to about 6 percent against a device figure of 7. Close, and labelled an estimate, because it is one.

## "GPU memory" is not one thing

On Apple silicon the GPU shares system memory, so the total is the machine's RAM. On the AMD integrated chip, the dedicated video memory showed 34 MiB in use out of 4 GiB while 5.7 GiB of shared memory was doing the actual work. Report only the first number and the GPU looks idle.

## What has not been proven

GPUTop has run on real Apple, AMD and Intel hardware. The NVIDIA path and the Windows port are built and tested against recorded samples only; the Windows build has passed a smoke test in CI and has never met a real Windows GPU. The README says the same thing, in a table, because a support matrix that hides its untested rows is worse than no matrix.

## See it run

There is a three-minute narrated tour on YouTube, recorded on a Mac and two Linux machines: [youtu.be/lc9gEUPa9Jw](https://youtu.be/lc9gEUPa9Jw).

## Using it

`gputop` gives the live display. `gputop load` prints the three averages. `gputop serve` keeps history and answers JSON and Prometheus requests on localhost, GET only. `gputop --json` gives one snapshot for scripts. No root, no C compiler, about 3,500 lines.

It now compares load to the number of cores, which is what it should have done all along.