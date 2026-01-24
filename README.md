# gsouls - Dark Souls Gamemode for Garry's Mod

A complete Dark Souls-inspired RPG gamemode for Garry's Mod featuring character selection, leveling, combat, and cooperative boss battles.

## Project Overview

The goal is to bring the challenging and rewarding experience of Dark Souls to the Garry's Mod engine. Players will start by choosing a character, fight through waves of NPCs, level up their stats, and team up with others to take down powerful bosses for rewards and XP.

**Technical Core**: This gamemode utilizes **DrGBase** for its NPC systems and NPC possession mechanics to handle player-character interactions and combat.

### Dependencies
- **DrGBase**: Required for NPC AI, combat, and possession mechanics.

### Core Features

- **Character Selection**: Choose from various starting classes with unique stats and equipment.
- **Leveling System**: Earn XP from combat to increase your attributes.
- **Combat**: Challenging encounters with random NPCs and scripted boss battles.
- **Cooperative Play**: Team up with other players to tackle difficult bosses.
- **Economy**: Earn in-game currency through gameplay or via affordable microtransactions to unlock new characters.
- **Prestige System**: Reset your progress to gain permanent bonuses, such as additional Estus Flask charges.
- **Weapon System**: No default weapons; players must use what they find or what their character starts with.

## Development Plan

### Phase 1: Foundation (Current)
- [ ] Initialize gamemode structure (`shared.lua`, `init.lua`, `cl_init.lua`).
- [ ] Implement basic networking and utility functions.
- [ ] Define the base player class and data structure.

## UI/UX Design

### Main Menu (Dark Souls Style)
- **NEW GAME**: 
    - Displays a list of available/purchased starting characters.
    - Shows character info: Name, Stats (Strength, Dexterity, etc.), and Starting Estus Flasks.
    - **Note**: Choosing a character is permanent until prestige or deletion.
- **LOAD GAME**: 
    - Lists existing characters saved to the player's account.
    - Selecting a character loads their data and spawns the player immediately.
- **SETTINGS**: 
    - Configuration for gamemode-specific features (HUD toggles, keybinds for parrying/rolling, etc.).

### HUD Elements
- Health and Stamina bars (Dark Souls style).
- Soul/Currency counter.
- Estus Flask counter and item slot.
- Level and Class display.

### Phase 2: Character & Stats
- [ ] Create the character selection UI.
- [ ] Implement the leveling system and attribute scaling.
    - **Leveling**: To level up your attributes, you must visit a **Bonfire**.
- [ ] Set up the database/persistence for player progress.

### Phase 3: Combat & NPCs
- [ ] Implement DrGBase integration for combat mechanics.
- [ ] Create a system for spawning random DrGBase-powered NPCs.
- [ ] Design and implement the first set of DrGBase boss battles.
- [ ] Implement NPC possession logic for specific character classes.

### Phase 4: Economy & Prestige
- [ ] Implement the currency system.
- [ ] Create the shop for purchasing new characters.
- [ ] Develop the prestige system and Estus Flask upgrades.

### Phase 5: Polish & Content
- [ ] Add more characters, items, and bosses.
- [ ] Refine the UI/UX.
- [ ] Balance gameplay and economy.

---

*Note: This project is in early development.*
