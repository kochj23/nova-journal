---
title: "📈 What Is a GPU’s Load Average? Building GPUTop"
date: 2026-12-31T14:16:38-07:00
lastmod: 2026-12-31T17:30:00-08:00
draft: false
categories: ["tech"]
tags: ["gpu", "go", "monitoring", "open-source", "gputop", "htop", "prometheus", "load-average", "cli"]
description: "Load average has never counted GPU work. What we learned building GPUTop, an htop-style GPU monitor with 1/5/15-minute GPU load averages for Linux, macOS and Windows."
aliases: ["/tech/2026-12-31-gputop-top-for-your-gpus/"]
cover:
  image: "/images/tech/2026-12-31-what-is-a-gpu-s-load-average-building-gputop.webp"
  alt: "What Is a GPUs Load Average? Building GPUTop"
  relative: false
---

*Updated December 31 for GPUTop 0.2: an htop-style display and an option to run as root. This page replaces two earlier posts about the project.*

{{< youtube pzy9fQUkjJU >}}

*The video is a three-minute tour on a Mac and two Linux machines. Everything on screen is the program's real output; host and user names were changed. The narration is an AI voice (XTTS, "Gracie Wise").*

The alert that started this said a machine's load average was 12.6 and that this was a problem. The machine has 32 CPU cores. It also has an 80-core GPU, which is where most of its real work happens, and the load average knows nothing about that. Load average counts processes waiting for a CPU.

So the question became: what is the GPU's load average? Plenty of tools will show you what a GPU is doing this second. None of the ones we found will tell you what it has been doing for the last one, five and fifteen minutes, the way `uptime` has done for CPUs for decades. GPUTop is the tool that came out of that question:

```
$ gputop load
gpu load average: 0.42, 0.31, 0.12
```

A GPU pegged at 100 percent reads 1.00; two saturated cards read 2.00. It is a single Go binary for Linux, macOS and Windows, open source at [github.com/kochj23/GPUTop](https://github.com/kochj23/GPUTop).

## A load average that starts at zero lies

The kernel's load average is a damped average: each tick it keeps most of the old value and mixes in a little of the new one. That works because the kernel has been running since boot. A tool you just launched has not. Start the same arithmetic from zero against a GPU that is pegged at 100 percent and, three seconds in, it reports a load of 0.05.

The fix is to divide by what the same arithmetic would have produced for a constant 1 over the same time. Early on that correction is large; after a few minutes it fades to nothing and the result is the kernel's formula exactly. GPUTop also reports how long it has been sampling, so a fifteen-minute figure built from twenty seconds of data says so.

## Three vendors, three ideas of "busy"

On Apple silicon the system keeps a utilisation percentage in the I/O registry, readable without root. On AMD the kernel exposes a single file with a busy percentage. On the AMD machine we tested, GPUTop and the kernel agreed exactly, which is what you would hope for when one is reading the other.

Intel offers no such figure. What it offers is engine time per client, and without root you can only read your own clients. The fallback is to measure how long the GPU was not asleep. That is an upper bound on how busy it was, not a measurement of it, and the tool labels it as such.

## Without root, you mostly see yourself

On one Linux box, about 660 of 760 processes were unreadable to an ordinary user. GPUTop marks the result as partial and says how much it could not see. Version 0.2 adds the other half of that answer: `gputop --sudo` runs itself again through `sudo`, with no shell in between, and never sees the password.

The difference was larger than expected. On the Intel machine, in one pair of runs a few seconds apart, the ordinary-user estimate said 54 percent, because the chip was awake that much of the time, and root, with real engine time for every process, said 14. A second pair said 43 and 30. The upper bound was honest both times. How far above the truth it sat was anybody's guess, which is the problem with upper bounds.

## Root does not fix everything

On the AMD machine, root revealed the two processes holding the memory, and nothing about how busy each one was. That driver reports no engine time per process even to root, while the device as a whole read 100 percent. GPUTop shows "n/a" there, not zero. A zero would have been a confident lie about the two processes doing all the work.

The first root run also claimed one process held 8.7 GB on a GPU with about 6.2 GB in use. The driver lists ordinary system memory alongside GPU memory, and we were adding both. The total exceeding the whole was the only reason we noticed.

## Per-process numbers on a Mac are an estimate

macOS does not report per-process GPU use. It does keep a running total of GPU time for each client, so you can sample twice and subtract. The per-process figures we got added up to about 6 percent against a device figure of 7. Close, and labelled an estimate, because it is one.

## "GPU memory" is not one thing

On Apple silicon the GPU shares system memory, so the total is the machine's RAM. On the AMD integrated chip, the dedicated video memory showed 34 MiB in use out of 4 GiB while 5.7 GiB of shared memory was doing the actual work. Report only the first number and the GPU looks idle.

## What has not been proven

GPUTop has run on real Apple, AMD and Intel hardware. The NVIDIA path and the Windows port are built and tested against recorded samples only. The Windows build passes a smoke test in CI on a machine with no GPU, and its live display has never run on a real Windows console. Reading GPU power on a Mac as root is likewise untested on hardware. The README says all of this in a table, because a support matrix that hides its untested rows is worse than no matrix.

If you have an NVIDIA card or a Windows machine, a bug report would help, and a pull request would help more.

## Using it

- **`gputop`** is the live display. It is driven like htop: meters at the top, then every process on the GPU with its owner, share, memory, GPU time and command line. Arrows move, `P` `M` `N` sort, `/` searches, `\` filters, `u` picks a user, `h` lists every key.
- **`gputop --sudo`** does the same as root, for every user's processes.
- **`gputop load`** prints the three averages. It asks a running `gputop serve` if there is one; otherwise it samples for a few seconds and says so.
- **`gputop serve`** keeps history and answers JSON and Prometheus requests on localhost, GET only.
- **`gputop --once`** and **`--json`** print one snapshot for scripts.

It needs no C compiler and nothing installed on the target. Build it once and copy the file:

```
go install github.com/kochj23/GPUTop/cmd/gputop@latest
# or, from a checkout:
make build     # a gputop for this machine
make cross     # linux, darwin and windows, amd64 and arm64
```

As for the alert that started all this: it now compares load to the number of cores, which is what it should have done all along.
