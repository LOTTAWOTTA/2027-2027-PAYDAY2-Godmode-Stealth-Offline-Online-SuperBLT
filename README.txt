PAYDAY 2 — God Mode + Stealth (Offline / SuperBLT)
=================================================

A simple PAYDAY 2 (PC) mod for SuperBLT.
It includes only 2 features for OFFLINE / SINGLE-PLAYER use:
1) God Mode
2) Stealth

Both features can be toggled with in-game hotkeys.


IMPORTANT (SAFETY & RESPONSIBLE USE)
------------------------------------
- Use this mod ONLY in offline/single-player sessions (when you play alone).
- Do NOT use this mod in public/online matches and do not use it to gain an advantage over other players.
- This mod does NOT modify game files on disk: it consists of Lua scripts loaded by SuperBLT at game runtime.
- This mod does NOT send data to the internet and does NOT collect personal information.
- Use mods at your own risk: game/SuperBLT updates may change behavior.
- If something goes wrong, you can safely remove the mod by deleting its folder from PAYDAY 2/mods.


FEATURES (DETAILED)
-------------------

1) God Mode (godmode.lua + toggle_godmode.lua)
   Purpose:
   - Enables invulnerability for the player in a solo session.

   How it works:
   - The script hooks PlayerDamage (lib/units/beings/player/playerdamage).
   - On player init/revive/update, it checks:
     a) whether God Mode is enabled (toggle state),
     b) whether you are playing solo/offline.
   - If both conditions are true, it calls set_god_mode(true).
   - If the mode is disabled or the session is not solo, it disables god mode (set_god_mode(false)).

   Toggle:
   - Assign a key in Options > Mod Keybinds: "Toggle God Mode (ON/OFF)".
   - Pressing the key switches the ON/OFF state.
   - A HUD hint is shown and a message is written to the log.

   Default:
   - ON.

2) Stealth (stealth.lua + toggle_stealth.lua)
   Purpose:
   - Makes solo stealth gameplay calmer by reducing AI/alert reactions that can break stealth.

   What it does (in solo/offline):
   - Blocks suspicion progress buildup.
   - Blocks "criminal spotted" reactions.
   - Blocks loud/alarm transitions (weapons hot / police called / alarm-related sync events).
   - Tries to keep whisper mode (stealth mode) active.
   - Blocks alert propagation (propagate_alert) so noise/suspicious actions do not cause panic.
   - In guard/cop logic (CopLogicIdle/Arrest/Travel/Sniper), ignores attention to the local player/criminals,
     so guards do not react just because you are nearby.
   - For the saw (SawWeaponBase) and raycast weapons (NewRaycastWeaponBase), suppresses alert checks (_check_alert),
     so saw/actions do not trigger alarms in solo.

   Toggle:
   - Assign a key in Options > Mod Keybinds: "Toggle Stealth (ON/OFF)".
   - Pressing the key switches the ON/OFF state.
   - A HUD hint is shown and a message is written to the log.

   Default:
   - ON.

   Limitation:
   - This feature is intended for solo play. It should not activate when you are not in a solo session.


WHY LUA (AND WHY THIS DESIGN)
-----------------------------
- PAYDAY 2 modding with SuperBLT uses Lua scripts.
- SuperBLT reads mod.txt (mod manifest) and attaches Lua files to game hooks (hook_id).
- Hooks allow behavior changes at runtime (while the game is running) without editing original game files.
- Lua is a good fit here because:
  - it is the native scripting language used by the PAYDAY 2/SuperBLT mod ecosystem;
  - no compiled binaries are required;
  - scripts are easy to read, audit, and remove;
  - small toggle scripts make it easy to turn features ON/OFF via keybinds.

Project structure:
- mod.txt      - SuperBLT manifest: name, version, hooks, keybinds
- godmode.lua  - God Mode logic
- stealth.lua  - Stealth logic
- toggle_*.lua - small scripts for ON/OFF keybind toggles


REQUIREMENTS
------------
- PAYDAY 2 (PC)
- SuperBLT installed: https://superblt.znix.xyz/


INSTALLATION
------------
1. Download the ZIP from GitHub (Code -> Download ZIP) or from Releases.
2. Extract the archive.
3. Copy the GodStealthOffline folder into your PAYDAY 2 mods folder:

   PAYDAY 2/mods/GodStealthOffline/

Example structure:

PAYDAY 2/
└── mods/
    └── GodStealthOffline/
        ├── mod.txt
        ├── godmode.lua
        ├── toggle_godmode.lua
        ├── stealth.lua
        └── toggle_stealth.lua

4. Launch PAYDAY 2.


KEYBIND SETUP
-------------
In game:
Options -> Mod Keybinds

Assign keys for:
- Toggle God Mode (ON/OFF)
- Toggle Stealth (ON/OFF)

When pressed, an ON/OFF hint will appear on screen.


UNINSTALL
---------
1. Close the game.
2. Delete the folder: PAYDAY 2/mods/GodStealthOffline/
3. Done (the mod does not modify game files).


REPOSITORY CONTENTS
-------------------
GodStealthOffline/      - Mod folder (copy to PAYDAY 2/mods)
  mod.txt               - SuperBLT manifest (hooks and keybinds)
  godmode.lua           - God Mode logic
  toggle_godmode.lua    - God Mode toggle
  stealth.lua           - Stealth logic
  toggle_stealth.lua    - Stealth toggle
README.txt              - Documentation/instructions
LICENSE                 - MIT license
.gitignore              - Git service file


COMPATIBILITY NOTE
------------------
The mod uses defensive checks (pcall / method checks) to reduce errors across game versions.
However, after major PAYDAY 2 or SuperBLT updates, hooks/logic may need updates.
