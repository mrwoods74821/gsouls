# gsouls - Dark Souls Gamemode for Garry's Mod

**Version: 0.2**

A complete Dark Souls-inspired RPG gamemode for Garry's Mod featuring character selection, leveling, combat, and cooperative boss battles.

## Project Overview

The goal is to bring the challenging and rewarding experience of Dark Souls to the Garry's Mod engine. Players will start by choosing a character, fight through waves of NPCs, level up their stats, and team up with others to take down powerful bosses for rewards and XP.

**Technical Core**: This gamemode utilizes **DrGBase** for its NPC systems and NPC possession mechanics to handle player-character interactions and combat.

### Dependencies
- **DrGBase**: Required for NPC AI, combat, and possession mechanics.

### Core Features

- **Character Selection**: Choose from various starting classes with unique stats and equipment.
- **Leveling System**: Earn XP from combat to increase your attributes. Includes **Level Loss** - losing a level after a specific number of consecutive deaths to help balance the game against scaled NPCs.
- **Combat**: Challenging encounters with random NPCs and scripted boss battles.
- **Dungeon Raids**: Key-gated cooperative challenges with high-tier rewards.
- **Weekly Boss Rotation**: A dynamic set of bosses that rotates every week to keep the world fresh.
- **Lock On System**: Ability to lock onto enemies for focused combat, mirroring the mechanics of Souls games.
- **Cooperative Play**: Team up with other players to tackle difficult bosses.
- **Status Effects**: Classic Souls-like ailments including Bleed, Poison, Curse, Scarlet Rot, and Frostbite.
- **Attributes & Stats**: Deep RPG system including Poise, Item Discovery, Attunement Slots, and scaling defenses.
- **Economy**: Earn in-game currency through gameplay or via affordable microtransactions to unlock new characters.
- **Prestige System**: Reset your progress to gain permanent bonuses, such as additional Estus Flask charges.
- **Inventory System**: Manage weapons, consumables, keys, and powerful talismans.
- **Weapon System**: Dynamic weapon switching system. Characters can equip and swap between different weapons found in the world.
- **Chat System**: Completely new chatbox UI with Global, Local, Guild, and Command channels.
- **Subtitles**: When players talk in chat, it will appear as Dark Souls styled dialogue/subtitles.
- **Gestures**: A system where players can perform gestures and emotes.
- **Trading System**: Players can trade items with each other.
- **Area Displays**: When you enter a new area, it will display the area you are in briefly.
- **Quality of Life UI**: Bonfire Lit screen, button prompts, tutorial prompts.
- **Guild System**: Team up with others under a unified guild banner.
- **Titles System**: Unlockable cosmetic titles that display alongside the player's name.
- **Dynamic Music & Soundscapes**: Immersive audio system with area-specific music and custom soundscapes that function independently of the map. Includes dedicated combat and boss themes.

### Controls

- **F**: Interact
- **CTRL**: Lock On
- **M3**: Switch Target
- **M1**: Attack
- **M2**: Shield
- **Shift + M2**: Parry
- **E**: Kick
- **SPACEBAR**: Dodge Roll & Jump
- **R**: Quick Item
- **ALT**: Alt Walk
- **F4**: Guild Menu
- **G**: Emotes Menu

## The World of GSouls

The world is divided into **three primary areas** of varying difficulty. Each area is a unique ecosystem filled with its own challenges:
- **Dungeons**: Each area contains unique dungeons. To unlock a dungeon, you must acquire a **Dungeon Key**.
- **Keys**: Dungeon Keys are acquired by defeating **Mini-Bosses** that roam the area.
- **Bosses**: Each area features powerful Main Bosses. These **Main Bosses are rotated every week**, ensuring that the world and its challenges are constantly evolving.
    - **Boss Essence**: Upon defeat, a Main Boss drops their unique **Essence**.
    - **Lore & Narrative**: Collecting Essence unlocks fragments of the world's lore, revealing the story leading up to the end-game.

## Social Features

### Guilds
Players can create **Guilds** and invite others to join them. Guilds are a great way to connect with players more closely, share strategies, and tackle the world's greatest challenges together. Use the **Guild Menu (F4)** to manage your guild or browse invitations.

### Trading
Survival often depends on the resources you have at hand. Players can **trade** with each other for consumable items, rings, talismans, and even key items. This player-driven economy allows for the redistribution of wealth and rare artifacts found in the most dangerous corners of the world.

## Development Plan

### Phase 1: Foundation (Current)
- [x] Initialize gamemode structure (`shared.lua`, `init.lua`, `cl_init.lua`).
- [x] Implement basic networking and utility functions.
- [x] Define the base player class and data structure.

## UI/UX Design

### Main Menu (Dark Souls Style)
- **NEW GAME**: [x]
    - Displays a list of available/purchased starting characters.
    - Shows character info: Name, Stats (Strength, Dexterity, etc.), and Starting Estus Flasks.
    - **Note**: Choosing a character is permanent until prestige or deletion.
- **LOAD GAME**: [x]
    - Lists existing characters saved to the player's account.
    - Selecting a character loads their data and spawns the player immediately.
- **SETTINGS**: [x]
    - Configuration for gamemode-specific features (HUD toggles, keybinds for parrying/rolling, etc.).

### HUD Elements
- [x] Health and Stamina bars (Dark Souls style).
- [x] Soul/Currency counter.
    - Souls death drop, can be picked up.
- [x] Estus Flask counter and item slot.
- [x] Level and Class display.
- [x] "YOU DIED" death screen.
- [x] Basic respawning system.
- [x] Custom Chatbox (Global, Local, Guild, and Commands).
- [x] Implement Subtitles system for chat dialogue.
- [x] Implement QoL UI (Bonfire Lit, Button Prompts).

### Phase 2: Character & Stats
- [x] Create the character selection UI.
- [x] Implement the leveling system and attribute scaling.
    - Leveling: To level up your attributes, you must visit a Bonfire.
    - Level Loss: Implement level reduction after consecutive deaths to balance dynamic NPC scaling to your skill level.
    - Advanced Stats: Implementation of Poise, Item Discovery, and Attunement Slots.
- [ ] Implement Status Effects System.
    - Bleed, Poison, Curse, Scarlet Rot, etc.
- [x] Implement Inventory System.
    - Weapons: Dynamic swapping and equipping of different melee and ranged weapons.
    - Consumables: Healing items, firebombs, buffs.
    - Keys: Progression items for gated areas and Dungeon Raids.
    - Talismans: Equippable items for passive stat boosts.
- [x] Set up the database/persistence for player progress.
- [x] Implement Guild System.
- [ ] Implement Trading System.
- [x] Implement Gestures/Emotes system.

### Phase 3: Combat & NPCs
- [x] Implement DrGBase integration for combat mechanics.
- [x] Implement a Lock On system for focused combat.
- [ ] Create a system for spawning random DrGBase-powered NPCs.
- [ ] Design and implement the first set of DrGBase boss battles.
- [ ] Weekly Rotating Boss System.
- [ ] Dungeon Raid System (Key-gated).
- [x] Implement NPC possession logic for specific character classes.

### Phase 4: Economy & Prestige
- [x] Implement the currency system.
- [ ] Create the shop for purchasing new characters and cosmetic Titles.
- [ ] Develop the prestige system and Estus Flask upgrades.

### Phase 5: Audio & Immersion
- [ ] Implement dynamic music system (Area-based).
- [ ] Create custom soundscape system.
- [ ] Add combat and boss music triggers.
- [ ] Implement Area Display system.

### Phase 6: Social & Polish
- [ ] Refine the UI/UX.
- [ ] Balance gameplay and economy.
- [ ] Balance performance.

### Phase 7: End-Game & Narrative
- [ ] **Lord of the Last Horizon** System:
    - Activated once all weekly rotated bosses have been defeated.
    - **Step 1: The Ultimate Challenge**: Players must first work together to defeat the **'Lord of a Dozen Worlds'**, an ungodly challenging final boss.
    - **Step 2: The Final Selection**: After the boss falls, a server-wide **Battle Royale** event activates.
    - Players fight to become the "Lord of the Last Horizon" and officially complete the current storyline.
    - The winner receives incredible, exclusive end-game rewards.
    - **World Reset**: Once a winner is declared, the gamemode world and story progression reset the following day. 
    - **Note**: Player attributes, stats, and levels are **preserved** and will not be reset.

## Known Issues / To-Fix / Tweaks
- [ ] Dark Souls base Hud health and stamina bars are not synced to what the actual stats of the characters are. This needs to be fixed.
- [ ] Reduce starting health and stamina of characters. (Below 200)
- [x] Fix NEW GAME spawning not making the spawn sound.
- [ ] Fix guild system invite UI, testing needed.
- [x] Make inventory UI fade in and fade out.
- [x] Make flasks replenish when resting at a Bonfire.
- [x] Make it so you cannot light or rest at a Bonfire when in combat for a duration.
- [ ] Improve Inventory UI dramatically.
- [x] Make NPC bodies disappear into dust like players after they die.