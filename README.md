# Xius Kill Streak (`XiusKillStreak`)

**Xius Kill Streak** is an arcade-style PvE and PvP kill streak announcer for the **Xius Core** suite featuring ten escalating milestone tiers, custom announcer sound packs, bloody pop-up banner typography, a rolling streak countdown timer, and level-aware target filtering.

---

## ✨ Key Features

- **Ten Escalating Milestone Tiers:** Tracks consecutive kills and triggers distinct visual banners and sound cues across ten escalating streak tiers (from **Double Kill** and **Killing Spree** up through **Rampage**, **Unstoppable**, and **Godlike**).
- **Custom Announcer Audio & Fonts:** Ships with bundled `.ogg` announcer voice lines and bold stylized banner typography with live audio/visual test triggers inside the settings panel.
- **Rolling Streak Countdown Timer:** Configurable kill-window timer resets on each qualifying kill and cleanly concludes your streak when time expires or upon death.
- **PvE & PvP Mode Controls:** Independently enable or disable streak tracking in open-world PvE, dungeons/raids, and PvP battlegrounds/world combat.
- **Green+ Level Filtering:** Automatically filters out trivial gray-level mobs so PvE streaks only count experience-granting (green or higher) targets.
- **Integrated Xius Core Workspace:** Opens directly inside **Xius Core** (`/xkill` or `/xius`) with real-time volume sliders, banner preview/repositioning, and per-tier sound testing.

---

## 💬 Slash Commands

Primary command: `/xkill` *(aliases: *`/xks`*, *`/xiuskillstreak`*)*

| Command | Action |
| :--- | :--- |
| `/xkill` | Open the **Kill Streak** settings page inside Xius Core |
| `/xkill test` | Trigger a sample kill streak banner and announcer cue |
| `/xkill reset` | Reset the active streak counter and restore default settings |

---

## ⚙️ Settings & Defaults

All settings are managed under **Xius Core -> Kill Streak**:

| Setting | Default | Description |
| :--- | :---: | :--- |
| **Enable Xius Kill Streak** | **On** | Enables kill streak tracking, banners, and announcer audio |
| **PvE Kill Streaks** | **On** | Tracks qualifying PvE kills (green-level or higher targets) |
| **PvP Kill Streaks** | **On** | Tracks PvP killing blows in battlegrounds and open-world combat |
| **Announcer Sound Effects** | **On** | Plays milestone audio cues on each streak tier |
| **Banner Pop-Up Display** | **On** | Displays animated milestone text banners on screen |
| **Streak Window Timer** | **On** | Enforces a rolling countdown between consecutive kills |

---

## 🧩 More From Xius

- **[Xius Core](https://www.curseforge.com/wow/addons/xius-core)** — Central dark-mode settings hub, Quality of Life automation, Flight Map upgrade, and Account Gold tracker
- **[Xius Debug](https://www.curseforge.com/wow/addons/xius-debug)** (`/xbug`) — Unified Lua error and taint capture viewer
- **[Xius Gear Set](https://www.curseforge.com/wow/addons/xius-gear-set)** (`/xgear`) — Equipment manager, slot flyouts, gear automation, and trinket queue
- **[Xius Instances](https://www.curseforge.com/wow/addons/xius-instances)** (`/xinst`) — Interactive dungeon maps, boss pins, loot viewer, and recommended routes
- **[Xius It's Dead](https://www.curseforge.com/wow/addons/xius-its-dead)** (`/xdead`) — DoT kill prediction overlays on unit frames and nameplates
- **[Xius Kill Streak](https://www.curseforge.com/wow/addons/xius-kill-streak)** (`/xkill`) — Ten-tier escalating PvE/PvP kill streak announcer
- **[Xius Layer Swap](https://www.curseforge.com/wow/addons/xius-layer-swap)** (`/xlayer`) — Open-world layer detection, swap requests, and automated hosting
- **[Xius Marks Bar](https://www.curseforge.com/wow/addons/xius-marks-bar)** (`/xmark`) — Compact raid marking bar, radial mark wheels, and pull timers
- **[Xius Max Graphics](https://www.curseforge.com/wow/addons/xius-max-graphics)** (`/xgfx`) — Tiered graphics presets, color tints, and gathering/quest sparkles
- **[Xius Spell Upgrade](https://www.curseforge.com/wow/addons/xius-spell-upgrade)** (`/xspell`) — Action-bar spell upgrade scanner and one-click upgrade workspace
- **[Xius Threat Meter](https://www.curseforge.com/wow/addons/xius-threat-meter)** (`/xthreat`) — Real-time group threat meter and out-of-combat Ability Threat Estimator
- **[Xius XP/Rep Tracker](https://www.curseforge.com/wow/addons/xius-xp-and-reputation-tracker)** (`/xxp`) — Movable XP, reputation, battleground record, and session telemetry HUD card

---

## 🔗 Community & Support

- **Author:** Xius ([Twitch](https://www.twitch.tv/xiustv) | [GitHub](https://github.com/XiusTV))
- **Community & PUG Hub (StaX):** [StaX Discord](https://discord.gg/staxforever)
- **Source Code & Bug Reports:** [GitHub Issues](https://github.com/XiusTV/XiusKillStreak/issues)

---

## 🤖 Development & AI Disclosure

Developed and maintained by **Xius** using AI-assisted development tools (Cursor / Grok Build and Google Antigravity) for Lua structuring and UI iteration, with all combat event tracking, audio cues, and streak rules verified by the author.
