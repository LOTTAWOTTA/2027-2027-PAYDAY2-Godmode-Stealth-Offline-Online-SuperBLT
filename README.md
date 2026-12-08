<img width="1280" height="640" alt="banner" src="https://github.com/user-attachments/assets/c8d40f5f-cc16-409b-8094-8990d64ee2b3" />


# PAYDAY 2 - God Mode + Stealth (Offline, Steam)

A lightweight **SuperBLT Lua mod** for **PAYDAY 2 (PC / Steam)** that adds two quality-of-life features for **offline / single-player** sessions:

- **God Mode**
- **Stealth Assist**

Both features are toggleable in-game via **Mod Keybinds**.

> **Warning**
> This mod is intended for offline/single-player use. If you choose to use it online, you do so entirely at your own risk.

---

## Screenshots

| Mod Keybinds | In-game toggles |
|---|---|
| <img width="235" height="86" alt="{33D4C1C2-62BD-468D-B6DB-A631A0C7D976}" src="https://github.com/user-attachments/assets/beaa92bb-adcb-4bd2-a572-e7633e9fc8e0" />
| <img width="492" height="85" alt="{F37122CC-B4D7-421F-9F2F-88A8EFE58D3E}" src="https://github.com/user-attachments/assets/f9e7a662-94f7-4c41-b4a0-f4d492fbadcf" />
 |

---

## Features

### God Mode
- Keeps the player alive by enabling god mode in **solo/offline** sessions.
- Automatically reapplies on spawn/revive/update (so it stays active during gameplay).
- Can be switched **ON/OFF** at any time with a keybind.
- **Default:** ON

### Stealth Assist (Solo)
Designed to make solo stealth less frustrating by preventing common stealth-breaking triggers:

- Blocks suspicion buildup when guards notice you.
- Prevents "criminal spotted" reactions.
- Prevents loud/alarm transitions (police called / weapons hot / alarm sync events).
- Helps keep whisper (stealth) mode active.
- Blocks alert propagation that can cause panic.
- Makes guards ignore local player/criminal attention in solo (so they don't react just because you're close).
- Suppresses saw/weapon alert checks that may trigger alarms in solo.

- Can be switched **ON/OFF** at any time with a keybind.
- **Default:** ON

---

## How It Works (Technical)

This mod is written in **Lua** and uses the **SuperBLT hook system**:

- `mod.txt` is the SuperBLT manifest (mod name, hooks, keybinds).
- Lua scripts are attached to game hooks and run at runtime.
- The mod checks whether the session is **solo/offline** before applying behavior.
- No original game files are modified.

---

## Requirements

- **PAYDAY 2 (PC, Steam)**
- **SuperBLT** installed: https://superblt.znix.xyz/

---

## Installation

1. **Install SuperBLT** (if you don't have it yet):  
   https://superblt.znix.xyz/

2. **Download this mod** from the [Releases](../../releases) page (or clone/download the repository ZIP).

3. **Extract** the archive.

4. **Copy the mod folder** into your PAYDAY 2 mods directory:
   ```text
   PAYDAY 2/mods/GodStealthOffline/
   ```
   Create the `mods` folder if it doesn't exist.

5. **Launch the game** and configure keybinds in:
   `Options -> Mod Keybinds`

---

## Notes

- Works only in **offline/single-player** sessions.
- If the mod doesn't load, verify that SuperBLT is installed correctly.
- After PAYDAY 2 updates, SuperBLT/mod hooks may require updates.

---

## License

This project is licensed under the **MIT License** - see [`LICENSE`](LICENSE).

## Support

If you'd like to support my work: https://www.donationalerts.com/r/lottawotta (USD / EUR / RUB)
