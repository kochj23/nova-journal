---
title: "GPUTop: top, but for your GPUs"
date: 2026-12-31T14:30:00-08:00
draft: false
categories: ["tech"]
tags: ["gputop", "gpu", "monitoring", "go", "prometheus", "load-average", "cli"]
description: "GPUTop brings the load average — the number Unix has had for CPUs for decades — to GPUs. Live display, JSON snapshots, and a Prometheus daemon, in one static Go binary."
cover:
  image: "/images/tech/2026-12-31-gputop-top-for-your-gpus.webp"
  alt: "GPUTop — top, but for your GPUs"
  relative: false
---

*A comprehensive walkthrough — the video below shows the same binary live on an Apple M3 Ultra and, cross-compiled, on a Linux node with an AMD Radeon; the narration is an AI voice (XTTS, "Gracie Wise").*

{{< youtube hDR3_2DSmv4 >}}

## The number every other GPU monitor forgets

Every GPU monitor shows you what the card is doing *this second*. On your own desktop that is fine. On a shared box, or a headless server you reach over ssh, it is the wrong number. The question that actually matters is the one Unix answered for CPUs decades ago: *has this thing been busy for the last quarter of an hour, or did I just catch a spike?* `uptime` still prints that for the CPU. Nothing printed it for the GPU.

**GPUTop** does. It keeps the same three exponentially-damped averages for GPUs that the kernel keeps for CPU load:

```
$ gputop load
gpu load average: 0.42, 0.31, 0.12
```

A GPU pegged at 100% reads **1.00**; two saturated cards read **2.00**. The figures are the 1, 5 and 15-minute averages, updated on every sample with the kernel's own formula. And because an average only means something over the time you have been sampling, every reading carries its `window_seconds` — so a real fifteen-minute figure is never mistaken for a twenty-second one.

## What it does

- **`gputop`** — the live display: per-GPU utilisation, memory, temperature and power where the platform exposes them, and a **per-process breakdown** so you can see which process is actually on the card. `p` sorts by GPU %, `m` by memory, `q` quits. If stdout is not a terminal it prints one plain snapshot instead, so it is safe in a pipe.
- **`gputop --once` / `--json`** — a single plain-text or JSON snapshot, then exit. The JSON form is the clean way to pull GPU state off a remote machine.
- **`gputop load`** — just the three averages. It asks a running `gputop serve` if one answers (a true rolling history); otherwise it samples for a few seconds and says so on stderr.
- **`gputop serve`** — a small daemon that samples continuously and exposes it over HTTP, including **Prometheus metrics** at `/metrics`, ready to scrape straight into Grafana.

## One binary, nowhere to hide

The whole thing is a single static Go binary — **no cgo, no root**, nothing to install on the target. It runs on **Linux, macOS and Windows**. Build it once, copy it to a server, and run it:

```
go install github.com/kochj23/GPUTop/cmd/gputop@latest
# or, from a checkout:
make build     # a gputop for this machine
make cross     # cross-compiled binaries for linux / darwin / windows, amd64 and arm64
```

Source and releases: **[github.com/kochj23/GPUTop](https://github.com/kochj23/GPUTop)**.

The GPU has had a thousand dashboards and not one load average. Now it has one.
