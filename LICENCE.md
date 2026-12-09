# Throne and Liberty Notes

Throne and Liberty notes for 2026. The write-up stays on Trait Builder, Weapon Pair, Contract Timer.

`throneandliberty` `mmorpg` `mmo` `open-world` `multiplayer` `rpg` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `documentation`

<p align="center"><a href="https://github.com/sandiamtroielle/throne-and-liberty-notes-2026/releases/latest"><img alt="Download — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=download&logoColor=white&labelColor=2a1848"></a><br>Click [Releases](https://github.com/sandiamtroielle/throne-and-liberty-notes-2026/releases/latest) to download the latest pack.
</p>

![Throne and Liberty preview](preview.png)

*Preview · Throne and Liberty · 2026*


> Throne and Liberty on Windows, macOS and Linux, 2026. Write-up for this season's settings.

Use the Download button above the picture. It is the only link. Mark kvw9.

After the picture: **Trait Builder**, **Weapon Pair**, **Contract Timer**, the disclaimer, notes and sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | This write-up on Throne and Liberty is not a studio post. It does not speak for the company. |
| Text only | The page is writing and sample settings. You do not run a program from this page. Mark e646. |
| No accounts | No login is collected here. Nothing on the page takes a payment. Mark 67p2. |
| Rules | The house rules of Throne and Liberty still apply. The host site has rules of its own. |
| Examples | Numbers in the tables are samples. They are not a product. Mark p3ys. |


## Functions

The sample files use the same names as the functions: Trait Builder, Weapon Pair, Contract Timer.

| Function | Note |
|---|---|
| **Trait Builder** | How Trait Builder is listed for Throne and Liberty. |
| **Weapon Pair** | The Throne and Liberty note for Weapon Pair. |
| **Contract Timer** | Contract Timer on the Throne and Liberty page. |

<details>
<summary><strong>Trait Builder</strong></summary>

How Trait Builder is listed for Throne and Liberty.

</details>

<details>
<summary><strong>Weapon Pair</strong></summary>

The Throne and Liberty note for Weapon Pair.

</details>

<details>
<summary><strong>Contract Timer</strong></summary>

Contract Timer on the Throne and Liberty page.

</details>

Throne and Liberty Notes is a planning companion for players who want their 2026 progression organized in one place. These Notes run on windows, macOS, and linux and are updated for 2026, covering the game's gear, combat, and daily systems without any extra software to install.

## Trait Builder

The Trait Builder section of the Throne and Liberty Notes helps you plan trait upgrades for your gear before you spend any materials.

Record each item, the traits you want to unlock, and the order you want to prioritize them.

Example settings: item name "Heroic Plate Armor", target traits "Max Health", "Melee Endurance", "Ranged Evasion", and a priority note for each.

Keep separate Notes for PvE and PvP sets so you can compare costs at a glance.

## Weapon Pair

The Weapon Pair section of the Throne and Liberty Notes lets you track the two weapons you run together and the skills that support each combination.

Write down your main hand, off hand, and the passive synergies you rely on. Example settings: pair "Longbow and Dagger", role "ranged burst", and a short Notes line about which skills you rotate.

This keeps every loadout idea in one place when you switch between group content and solo play.

## Contract Timer

The Contract Timer section of the Throne and Liberty Notes is a simple written log for your daily and weekly contracts. List each contract, its reset window, and the reward you are chasing.

Example settings: contract "Resistance Contracts", reset "daily", and a Notes line for the reward type. Use it to plan which contracts to finish first each day so nothing expires before you get to it.

## Keeping Notes Updated

These Throne and Liberty Notes are updated for 2026 and work the same way on windows, macOS, and linux. Everything is text and example settings, so you can copy, edit, and reorganize your Notes whenever the game changes.

Use the Trait Builder, Weapon Pair, and Contract Timer sections together as a single reference for your Throne and Liberty sessions.

## Search words around Throne and Liberty. Mark az9g.

A short query still lands on this Throne and Liberty page. Mark u4gn.

- Throne and Liberty menu. Mark s2gr.
- Throne and Liberty settings. Mark n9xg.

The notes behind the words are Trait Builder, Weapon Pair, Contract Timer.

## Code and configs

### Profile

```json
{
  "repo": "throne-and-liberty-notes-2026",
  "build": "fwcm-31bec9",
  "channel": "community",
  "game": "Throne and Liberty",
  "overlay": {
    "hotkey": "F8",
    "scale": 1.25,
    "opacity": 0.81,
    "tick_ms": 25
  },
  "modules": {
    "trait_builder": {"enabled": true, "weight": 7},
    "weapon_pair": {"enabled": true, "weight": 8},
    "contract_timer": {"enabled": false, "weight": 7},
    "radar": {"enabled": true, "weight": 1}
  },
  "local_api": "http://127.0.0.1:47731/status"
}
```

### Notes

```python
# configs/load_profile.py  — build fwcm-31bec9
import json
from pathlib import Path

PROFILE = Path("configs") / "throne-and-liberty-notes-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"trait_builder", "weapon_pair", "contract_timer"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Throne and Liberty community", profile.get("build", "fwcm-31bec9"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; throne-and-liberty-notes-2026.ini  — do not commit local overrides
[overlay]
hotkey=F8
scale=1.25
opacity=0.81
tick_ms=25

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.27.3

[notes]
build=fwcm-31bec9
genre=mmorpg
```

### Layout

```text
throne-and-liberty-notes-2026/
  LICENCE.md
  configs/
    throne-and-liberty-notes-2026.json
    throne-and-liberty-notes-2026.ini
  notes/
    mjcsf-patch.txt
```

### Changelog

- `3a59a7a` fix hotkey capture when the game is focused — Trait Builder
- `85628ed` drop unused menu page — Contract Timer
- `bbfbcff` retune overlay tick — Weapon Pair
- `299fcdc` fix hotkey capture when the game is focused — Trait Builder
