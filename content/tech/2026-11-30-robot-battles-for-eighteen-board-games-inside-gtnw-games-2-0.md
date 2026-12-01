---
title: "🤖 Robot Battles for Eighteen Board Games: Inside GTNW Games 2.0"
date: 2026-11-30T17:54:02-07:00
draft: false
categories: ["tech"]
tags: ["games", "gtnw", "metal", "scenekit", "swift"]
description: "How one shared battle stage, animated move plans and a handful of Metal features gave every board game the chess battles."
cover:
  image: "/images/tech/2026-11-30-robot-battles-for-eighteen-board-games-inside-gtnw-games-2-0.webp"
  alt: "Robot Battles for Eighteen Board Games: Inside GTNW Games 2.0"
  relative: false
---

*Published Monday, November 30, 2026 at 05:54 PM PT*

*Burbank · Monday, November 30, 2026 · 5:54 PM · 66°F, 83% humidity, wind 0 mph SE (gusts 2), 29.28 inHg, UV 0, PM2.5 3, 0.03" rain today*

GTNW Games has eighteen games besides chess, and they used to look like it. Checkers were glowing discs. Reversi was coloured tiles. Chess had a cast of robots and thirty-six choreographed battles, while everything else had a click and a fade.

## One stage for every fight

Chess's battle code used to know about chess: which square was e4, what a knight was, where the camera should sit for an 8×8 board. The first job was to pull it out into a single shared stage that knows only positions in space, robot models, two colour schemes and the size of a square.

Chess now hands it two robots and a pair of coordinates. So does Checkers, and so does Global Conquest, whose map is not a grid at all. Distances scale with the cell size, so a hop on a small Gomoku board and a march across the Conquest map feel equally weighty. Chess at the lowest carnage setting plays exactly as it did before, and a test checks that.

Every game reports a rank for each piece, from 0 to 5, which maps onto the chess cast from Drone to Regent. A plain checker is a Drone, and it becomes a Regent when it is crowned. A Global Conquest army grows from Drone to Bastion as it gets bigger. Six seat colour schemes cover up to six players.

## Moves are animated, not swapped

The board used to redraw after every move. Now each move is turned into a plan by comparing the before and after states: this piece slid from here to there, this one hopped twice, these three were captured, this one changed colour. That plan is plain data, so it can be unit-tested without drawing anything, and a second layer acts it out.

Checkers multi-jumps hop square by square, with a fight at each landing. Connect Four discs fall down the column. Go stones and Gomoku pieces beam in. Reversi flips are a quick spin and a change of paint. Mancala seeds are sown one pit at a time. Battleship shells arc across the screen and either splash with a ripple or hit, explode and leave the hull burning.

Moves from the AI or a network opponent queue up and play in order, and a 45-second watchdog unlocks the board if anything ever gets stuck.

## More ways to lose

A move that captures one piece gets a full battle: the camera swings in, the attacker closes, and the victim either is destroyed, kneels, or survives the hit (Global Conquest counter-strikes, Reversi flips). A move that captures many gets one full battle, a few quick strikes and a volley for the rest. Space, Esc or a click skips to the end.

There are six new attacks: saw charge, missile swarm, railgun, flamethrower, harpoon yank and drone swarm. There are seven new ways to die: torn apart, head roll, oil geyser, burning wreck, meltdown, shrapnel storm and short circuit. The hydraulic fluid, oil and scorch marks stay on the board, up to 150 of them, so a long game of Checkers ends on a battlefield. At the lowest carnage setting nothing spills, and a test checks every kill style to make sure.

## What Metal is doing

The app draws with SceneKit, Apple's 3D scene framework, which runs on Metal, Apple's graphics API.

What made the cut:

- **A generated HDR environment.** A high-dynamic-range picture of a dark war room is drawn in code at launch and used to light every scene, so metal robots have something real to reflect.
- **Shader modifiers.** These are small Metal programs attached to materials. They give a glowing edge to a dissolving robot, a pulse of energy in the weapons, a hologram shimmer on highlighted squares, flames that wobble and scanlines on the card table.
- **One full-screen Metal pass.** It handles shockwave ripples and heat shimmer after the scene is drawn.
- **Physically based materials, shared per side.** One material for a whole fleet means fewer state changes per frame.
- **Shaders compiled before they are needed.** The first explosion does not stutter.
- **Drawing only when something moves.** An idle board costs almost nothing. During a battle the view runs at the screen's maximum refresh rate, 120 Hz on a ProMotion display.

A single Quality setting (Standard, High or Ultra) controls all of it. Ultra adds depth of field on the battle camera and denser particles. On the Mac Studio at Ultra, a Checkers battle took under one millisecond of GPU time per frame.

What was left out, on purpose: MetalFX upscaling, hardware ray tracing and mesh shaders. They solve problems a board game does not have, and moving off SceneKit to use them would have cost months for a picture nobody would notice. Extended dynamic range brightness was tried and dropped, because SceneKit does not expose the drawable format it needs.

## Checking it

The 2.0 test run includes rendering tests that draw frames offscreen and check they are not blank, battle tests that run every kill style to completion, and a frame-time budget test that fails if the chessboard takes more than 33 milliseconds to draw. One of those tests caught a real crash before release: motion blur switched on before there was anything to draw into. Every engine rule also runs through a separate harness of about 79,000 checks.

GTNW Games 2.0.0 is open source at [github.com/kochj23/GTNWGames](https://github.com/kochj23/GTNWGames). The battle stage lives in `Render/BattleStage.swift` if you want to see how a robot is torn apart in Swift.