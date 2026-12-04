# Tether Swap

A small top-down arcade game made in **Godot 4.7**.
You play Rook, the last Tether Knight. Fight down eight floors of a slime-filled keep, grab every coin, open each portal, and defeat Glob the Slime King.

## How to run it

1. Install Godot 4.7 or newer.
2. Open Godot, click **Import**, and pick the `project.godot` file in this folder.
3. Press **F5** to play. The game starts on the menu.

## Controls

| Action | Keys |
| --- | --- |
| Move | WASD or arrow keys (hold to keep moving) |
| Slash | J or X |
| Tether | Space |
| Whirlwind skill | K or C (once bought) |
| Magic Bolt skill | L or V (once bought) |
| Dodge roll | Shift or I |
| Drop a bomb | B or U |
| Pause | Esc or P |

## Story

Glob the Slime King oozed up from the deep, swallowed the keep's gold and sealed every gate. Rook, the last of the Tether Knights, has to fight down eight floors to stop him.

- Short scenes with talking portraits play before levels 1 to 8. The text types out letter by letter.
- Space, Enter, J or a click moves to the next line. Esc skips the whole scene.
- Level 8 is the boss fight against Glob. A short ending plays after you beat him, then you can keep going in endless mode.
- The keep is called Emberhold in the fire biome and Frosthold in the ice biome.
- Each scene plays once per session, so it doesn't repeat if you retry after a game over.

The lines are in `story.gd`, so they are easy to change.

## How to play

- **Goal:** collect every coin on the map. This opens the portal. Step into the portal to finish the level.
- **Hearts:** you start with 3. Touching an enemy or a pit costs one heart. You blink for a moment after a hit and cannot be hurt while blinking. You get one heart back between levels.
- **Slash:** hits the three tiles in front of you and pushes enemies back. Push an enemy into a pit for bonus points.
- **Tether:** press Space to drop an anchor. Press Space again to zip back to it. Enemies on the line get cut. An enemy standing on the anchor gets thrown to where you were.
- **Blast:** every 3 coins charge a blast. Your next zip explodes at both ends.
- **Dodge roll:** Shift rolls you 2 tiles forward. You can't be hurt mid-roll. 1.2 second cooldown.
- **Bombs:** B drops a bomb that explodes after 1.6 seconds, hitting everything around it, including you. You start with one and can buy more.
- **Status effects:** the Magic Bolt and bombs burn enemies in the fire biome (damage over time) and chill them in the ice biome (slower). Perks can make slashes burn, chill or poison too.
- **Spike traps:** from level 2, floor spikes pop up every 3 seconds with a click. They hurt you and enemies.
- **Treasure chests:** step on one to open it for gold, a bomb, a heart or a power-up. Elite enemies always drop one.
- **Gold:** coins give 3 gold, defeated enemies drop gold, and clearing a level gives a bonus. Spend it in the shop between levels.
- **Game over:** when you run out of hearts. Your best score is saved.

## Perks

After every level you pick 1 of 3 random perks for the rest of the run:

| Perk | Effect |
| --- | --- |
| Sharp Edge | +1 weapon damage |
| Quick Hands | Attack 30% faster |
| Thorns | Enemies that touch you take damage |
| Elemental Blade | Slashes burn (fire) or chill (ice) |
| Venom | Slashes poison |
| Demolition | +3 bombs and a bigger blast |
| Acrobat | Roll cooldown halved |
| Greed | +50% gold |
| Iron Heart | +1 max heart and heal (can be picked again) |
| Last Stand | Survive one deadly hit per floor |

## Souls and permanent upgrades

When a run ends you earn souls (2 per level reached, plus 1 per 4 kills, and 15 for beating Glob). They are saved forever. Spend them with **Upgrades** on the menu:

| Upgrade | Effect | Levels |
| --- | --- | --- |
| Vigor | +1 starting heart | 2 |
| Fat Purse | +20 starting gold | 3 |
| Bomb Satchel | +1 starting bomb | 3 |
| Aegis | Start every run with a shield | 1 |

## Daily run

**Daily Run** on the menu plays a run with maps built from today's date, so everyone who plays that day gets the same floors. Your best daily score shows on the menu.

## The shop

After every level you visit the Wandering Wizard before going deeper. Buy with a click. He talks back, and every purchase has its own sound and a burst of sparkles. Everything you buy lasts for the whole run.

**Weapons.** Each one has its own sprite, swing and stats. Bought weapons can be swapped for free.

| Weapon | Price | Damage | Notes |
| --- | --- | --- | --- |
| Rusty Sword | start | 1 | Hits the 3 tiles in front |
| Katana | 35 | 1 | Swings twice as fast |
| Spear | 45 | 2 | Hits 2 tiles straight ahead |
| Battle Axe | 55 | 2 | Hits the 3 tiles in front |
| Big Hammer | 80 | 3 | Slow, but cracks the floor with a shockwave and shakes the screen |
| Golden Sword | 140 | 3 | Fast, and reaches 2 rows deep |

**Skills.**

| Skill | Price | Effect |
| --- | --- | --- |
| Whirlwind | 40 | K: spin and hit all 8 tiles around you. 4 second cooldown |
| Magic Bolt | 50 | L: fire a bolt that flies until it hits a wall or enemy, then explodes in a 3x3 area. 2.5 second cooldown |
| Coin Magnet | 30 | Also grab coins on the tiles next to you |
| Swift Boots | 35 | Move 20% faster |
| Lifesteal | 60 | Every 8th kill heals a heart |

**Potions.**

| Potion | Price | Effect |
| --- | --- | --- |
| Health Potion | 15 | Restore 1 heart |
| Heart Elixir | 60 | +1 max heart (up to 5) |
| Ward Potion | 20 | Start the next level with a shield |
| Lucky Brew | 25 | Double gold on the next level |
| Bomb | 12 | +1 bomb |

Skill cooldowns show in the bottom-left corner during a level.

## Levels and maps

Every level is built at random. Coins, pits, enemies, your start tile and the portal are placed in new spots each time. A pit is never placed where it would block off part of the map.

There are six map layouts:

| Level | Map | What it looks like |
| --- | --- | --- |
| 1 | Open Field | A few scattered blocks |
| 2 | The Pillars | A regular grid of pillars |
| 3 | Crossroads | A big cross with a gap in each arm |
| 4 | Four Chambers | Four rooms joined by doors |
| 5 | The Gauntlet | Long walls with gaps at the top and bottom |
| 6 | Ruins | Broken wall pieces |

After level 6 the layout is picked at random. Each level adds more coins, pits and enemies, and the enemies get a little faster. New enemy types join as you go deeper.

From level 3, a floor can roll a random twist, shown when the level starts:

| Twist | Effect |
| --- | --- |
| Gold Rush | Double gold |
| Swarm | More monsters, spawning faster |
| Elite Floor | More big slimes and orcs, 1.5x gold |
| Blessed | Three extra power-ups on the floor |

After level 8 the game keeps going. Enemies get extra health, and the Slime King comes back every 8 levels.

## Enemies

| Enemy | Hits to beat | What it does |
| --- | --- | --- |
| Slime | 1 | Hops toward you along the shortest path |
| Big slime | 2 | Same as a slime, but slower. Appears from level 3 |
| Goblin | 2 | When it lines up with you, it flashes red, then charges up to 5 tiles in a straight line. Appears from level 2 |
| Skeleton | 2 | Fast. Appears from level 3 |
| Orc warrior | 4 | Slow and tough, drops lots of gold. Appears from level 5 |
| Imp | 1 | Fast, comes in packs of three. Appears from level 4 |
| Necromancer | 2 | Flashes, then fires a curse orb along a row or column. Slash the orb to parry it. Appears from level 4 |
| Orc shaman | 3 | Heals hurt monsters near it every 4 seconds. Appears from level 6 |
| Elite (any type) | 2x + 1 | Bigger, glows gold, drops a treasure chest and extra gold. From level 4 |
| Glob the Slime King | 14 | The level 8 boss. Wears a crown, can't be pushed into pits and calls in slimes. He jumps and slams the floor around him; the tiles flash red first. At half health he becomes **enraged**: faster, a bigger slam, and slime rain that marks tiles around you in red. His health bar shows at the bottom of the screen |

Step sideways when a goblin flashes red.

## Power-ups

They appear on the map over time and sometimes drop from enemies.

| Power-up | Effect |
| --- | --- |
| Heart | +1 heart (up to 5) |
| Shield | Blocks the next hit |
| Haste | Move faster for 8 seconds |
| Freeze | Enemies stop for 5 seconds |
| Fury | Slash hits all around you and does double damage for 8 seconds |

## Biomes

Pick one on the menu. It changes the colours, your knight and the enemies.

- **Fire:** lava pits, fire knight, blue slimes, cyan-mace goblins.
- **Ice:** frost pits, ice knight, red slimes, red-mace goblins.

## Animation and effects

The knights, slimes, goblins and coins use hand-drawn frame animation from [DungeonTileset II by 0x72](https://0x72.itch.io/dungeontileset-ii) (CC0). Each one has its own idle loop, and the knight and goblins have run cycles. Code adds tweens and particles on top.

- The knight plays its run cycle while moving and its idle loop while standing. The sword is a separate piece turned smoothly by code. The slash raises the sword, swings it through a fading smear and settles back. The tether dash thrusts the sword forward and leaves fading afterimages.
- Goblins switch to their run cycle when they wind up and charge. Coins spin.
- The knight also breathes while standing still, kicks up dust, spins into the portal at the end of a level and spins away on a game over.
- Slimes jiggle and hop. They freeze in place under the Freeze power-up.
- Defeated enemies burst into goo in their own colour and leave a splat on the floor that fades away.
- Hits flash white and throw sparks. Big hits pause the game for a split second (hit-stop) and shake the screen.
- Pits give off embers (fire) or frost sparkles (ice). The portal swirls once it opens.
- The portal has a rune for every coin on the map. Each coin lights one up with a chime. When the last one lights, the portal bursts open with a flash, a beam of light, spinning arms and particles that swirl into it. Stepping in pulls the knight inside with a white flash.
- Effects drawn in code: fiery explosions with smoke for kills and bolts, star sparks on every hit, a ground shockwave for the hammer, a glowing bolt with a trail.
- The camera zooms in at the start of each level, and screens fade to black between scenes.
- The hearts shake when you lose one, the coin counter pops on each coin, and banners and titles bounce in.
- The menu title sways and embers drift up the screen.

## Sound

All sounds are in `audio/` and are played through two helpers in `GameData.gd`:
`GameData.sfx("coin")` for effects and `GameData.music("menu")` for music.
To swap a sound, replace its `.ogg` file and keep the name.

| File | Plays when | Source |
| --- | --- | --- |
| `music_menu.ogg` | Title screen | Retro Game Music Pack by Juhani Junkala (CC0) |
| `music_fire.ogg`, `music_ice.ogg` | In a level, by biome | Retro Game Music Pack by Juhani Junkala (CC0) |
| `music_boss.ogg` | The Slime King fight | Retro Game Music Pack by Juhani Junkala (CC0) |
| `music_story.ogg` | The ending | Retro Game Music Pack by Juhani Junkala (CC0) |
| `victory.ogg`, `game_over.ogg` | Level clear, game over | Homebrew VGM jingles by Beatscribe (CC0) |
| `coin.ogg` | Coin picked up | Kenney (CC0) |
| `sword.ogg`, `enemy_hit.ogg` | Slash, enemy hit | Kenney RPG Audio, Impact Sounds (CC0) |
| `anchor.ogg`, `zip.ogg` | Anchor dropped, zip back to it | Kenney Interface Sounds, Digital Audio (CC0) |
| `explosion.ogg` | Charged blast, Slime King defeated | Kenney Sci-Fi Sounds (CC0) |
| `slime.ogg`, `goblin.ogg` | Slime or goblin defeated | Kenney Sci-Fi Sounds, FPS Starter Kit (CC0) |
| `spikes.ogg`, `hurt.ogg`, `shield_break.ogg` | Stepping on a pit, losing a heart, shield blocking | Kenney Impact Sounds (CC0) |
| `powerup.ogg`, `haste.ogg`, `heal.ogg` | Power-up, speed boost, heart restored | Kenney Digital Audio (CC0) |
| `portal.ogg`, `warp.ogg`, `rune.ogg` | Portal opens, entering the portal or leaving the shop, a portal rune lights up | Kenney Digital Audio (CC0) |
| `buy.ogg`, `equip.ogg`, `error.ogg`, `potion.ogg`, `unlock.ogg` | Buying, equipping a weapon, not enough gold, drinking a potion, learning a skill or a floor twist | Kenney RPG Audio, Interface Sounds, Digital Audio (CC0) |
| `spin.ogg`, `heavy.ogg` | Whirlwind, Big Hammer swing | Kenney RPG Audio, Impact Sounds (CC0) |
| `bolt.ogg`, `bolt_hit.ogg` | Magic Bolt cast and explosion | Kenney Sci-Fi Sounds (CC0) |
| `bones.ogg`, `orc.ogg` | Skeleton or orc defeated | Kenney Impact Sounds (CC0) |
| `dodge.ogg`, `fuse.ogg`, `bomb.ogg` | Dodge roll, bomb placed, bomb explodes | Kenney RPG Audio, Sci-Fi Sounds (CC0) |
| `shoot.ogg`, `shaman.ogg`, `elite.ogg` | Necromancer fires, shaman heals, elite appears | Kenney Sci-Fi Sounds, Digital Audio (CC0) |
| `trap.ogg`, `slam.ogg` | Spikes and red warnings, boss slam lands | Kenney RPG Audio, Sci-Fi Sounds (CC0) |
| `burn.ogg`, `chill.ogg`, `poison.ogg` | Status effect applied | Kenney Sci-Fi Sounds, Impact Sounds (CC0) |
| `chest.ogg`, `upgrade.ogg` | Chest opens, permanent upgrade bought | Kenney RPG Audio, Digital Audio (CC0) |
| `roar.ogg`, `summon.ogg` | Slime King appears or dies, Slime King calls slimes | Kenney Sci-Fi Sounds, Digital Audio (CC0) |
| `blip.ogg`, `click.ogg` | Story text typing, any button | Kenney Interface Sounds (CC0) |

Character art and animation frames: [DungeonTileset II](https://0x72.itch.io/dungeontileset-ii) by 0x72 (CC0).

CC0 means free to use for anything, with no credit required.

## What we built

This is the list of changes made to the first version of the game.

1. **Random maps.** The level is no longer placed by hand in `main.tscn`. `main.gd` builds it when the level starts.
2. **Random placement.** Pits, coins and enemies go on random free tiles, away from the player.
3. **Objective and levels.** Coins open a portal. The portal ends the level. Levels go on forever and get harder.
4. **Hearts.** The player has HP instead of dying in one hit.
5. **Attacks.** A sword slash was added. The tether now cuts enemies on the way back.
6. **Power-ups.** Five kinds, listed above.
7. **New interface.** A top bar (hearts, level, coins, charge, score), pop-up banners, and pause, level-clear and game-over screens. The menu was redone with biome cards.
8. **Goblin enemy.** A new enemy that charges in a straight line.
9. **Pixel font.** A 5x7 pixel font drawn in code, so the text matches the pixel art.
10. **Dungeon look.** Panels and buttons are framed in carved stone blocks, a brick wall sits behind the menu and around the arena, and two torches flicker beside the title. All of it is drawn in code.
11. **Art fixes.** Sprites are cropped and sized in code. Pictures with a white background get the background cut out when they load.
12. **Story.** Eight chapters of dialogue with portraits, a boss fight against Glob the Slime King on level 8, and an ending.
13. **Animation.** Hand-drawn idle and run cycles for the knight, goblins, slimes and coins, a code-swung sword with a smear trail, dash afterimages, breathing, hopping, squash and stretch, particles, goo splats, hit-stop, camera zoom and screen fades.
14. **Sound.** Music for the menu, each biome, the boss and the ending, plus sound effects for every action.
15. **Progression.** Gold, a shop between levels with 6 weapons, 5 skills and 4 potions, two new enemies (skeleton, orc), random floor twists and endless scaling.
16. **Portal and effects.** A rune portal that charges up with each coin, then opens with a beam and a swirl, plus animated explosions, sparks and shockwaves.
17. **Roguelike update.** Dodge roll, bombs, status effects, spike traps, chests, three new enemies, elites, a two-phase boss, perks, souls with permanent upgrades, and a daily run.

## Files

| File | What it does |
| --- | --- |
| `GameData.gd` | Shared data (score, hearts, level, biome), colours, key setup, the pixel font, the UI style, sound, particles and screen fades. Loaded automatically when the game starts |
| `main.gd` | Runs one level: builds the map, places everything, and applies the rules |
| `board.gd` | Draws the floor and walls |
| `player.gd` | The knight: moving, slashing, tether, taking damage |
| `enemy.gd` | Every enemy, elites, status effects and the Slime King's attacks |
| `coin.gd` | The spinning coin |
| `hazard.gd` | The pit with a flame |
| `gfx.gd` | Shapes drawn in code: anchor, portal, power-ups and effects |
| `hud.gd` | The in-game interface |
| `menu.gd` | The title screen |
| `shop.gd`, `shop.tscn` | The Wandering Wizard's shop between levels |
| `story.gd` | All the story lines, and which level each scene plays before |
| `dialogue.gd` | The dialogue box: portrait, name, typing text |
| `audio/` | Music and sound effects |
| `anim/*_f0.png` to `*_f3.png` | Animation frames for the knights, goblins, slimes, skeletons, orcs, imps, the necromancer, the shaman, the wizard, coins, chests and spike traps. From DungeonTileset II by 0x72 (CC0) |
| `anim/weapon_*.png`, `anim/flask_*.png` | Weapon and potion pictures. From DungeonTileset II by 0x72 (CC0) |
| `main.tscn`, `menu.tscn` | The two scenes. Both are almost empty because the scripts build everything |
| `player.tscn`, `enemy.tscn`, `coin.tscn`, `hazard.tscn` | Small scenes for each object |

Not used any more, but still in the folder: `wall.tscn`, `anchor.tscn`, `collision_shape_2d.gd`.

## Things to know

- The game has been tested with automated runs, not long play sessions. Enemy speed, damage, spawn rates and the Slime King's health may need tuning.
- The pixel font only has capital letters, numbers and basic punctuation. Lowercase letters show as capitals.
- Font sizes should be multiples of 8 (16, 24, 32...) so the pixels stay sharp.

## Scripts

The full code for every script is below. Click a file name to open it.

<details><summary><code>GameData.gd</code></summary>

```gdscript
extends Node

const SAVE_PATH := "user://bb_save.cfg"
const START_HP := 3
const HP_CAP := 5

var biome: String = "fire"
var level: int = 1
var total_score: int = 0
var hp: int = START_HP
var max_hp: int = START_HP
var best_score: int = 0
var best_level: int = 0
var gold: int = 0
var weapon: String = "sword"
var owned: Array = ["sword"]
var skills: Array = []
var ward := false
var lucky := false
var bombs := 0
var perks: Array = []
var run_kills := 0
var souls := 0
var upgrades := {}
var daily := false
var daily_best := 0

const PERKS := {
	"sharp": {"name": "SHARP EDGE", "desc": "+1 weapon damage"},
	"quick": {"name": "QUICK HANDS", "desc": "Attack 30% faster"},
	"thorns": {"name": "THORNS", "desc": "Enemies that touch you take damage"},
	"elemental": {"name": "ELEMENTAL BLADE", "desc": "Slashes burn or chill enemies"},
	"venom": {"name": "VENOM", "desc": "Slashes poison enemies"},
	"bomber": {"name": "DEMOLITION", "desc": "+3 bombs, bigger blasts"},
	"acrobat": {"name": "ACROBAT", "desc": "Roll cooldown halved"},
	"greed": {"name": "GREED", "desc": "+50% gold"},
	"tough": {"name": "IRON HEART", "desc": "+1 max heart and heal"},
	"laststand": {"name": "LAST STAND", "desc": "Survive one deadly hit per floor"},
}
const UPGRADES := {
	"vigor": {"name": "VIGOR", "desc": "+1 starting heart", "max": 2, "cost": 25},
	"purse": {"name": "FAT PURSE", "desc": "+20 starting gold", "max": 3, "cost": 15},
	"satchel": {"name": "BOMB SATCHEL", "desc": "+1 starting bomb", "max": 3, "cost": 15},
	"aegis": {"name": "AEGIS", "desc": "Start runs with a shield", "max": 1, "cost": 40},
}

const WEAPONS := {
	"sword": {"name": "RUSTY SWORD", "tex": "weapon_regular_sword", "dmg": 1, "cd": 0.3, "reach": 1, "wide": true, "price": 0, "sound": "sword", "desc": "Trusty and balanced"},
	"katana": {"name": "KATANA", "tex": "weapon_katana", "dmg": 1, "cd": 0.15, "reach": 1, "wide": true, "price": 35, "sound": "sword", "desc": "Twice as fast"},
	"spear": {"name": "SPEAR", "tex": "weapon_spear", "dmg": 2, "cd": 0.3, "reach": 2, "wide": false, "price": 45, "sound": "sword", "desc": "Hits 2 tiles ahead"},
	"axe": {"name": "BATTLE AXE", "tex": "weapon_axe", "dmg": 2, "cd": 0.34, "reach": 1, "wide": true, "price": 55, "sound": "sword", "desc": "Double damage"},
	"hammer": {"name": "BIG HAMMER", "tex": "weapon_big_hammer", "dmg": 3, "cd": 0.55, "reach": 1, "wide": true, "price": 80, "sound": "heavy", "desc": "Crush and shake"},
	"golden": {"name": "GOLDEN SWORD", "tex": "weapon_golden_sword", "dmg": 3, "cd": 0.24, "reach": 2, "wide": true, "price": 140, "sound": "sword", "desc": "Legendary reach"},
}
const SKILLS := {
	"spin": {"name": "WHIRLWIND", "key": "K", "cd": 4.0, "price": 40, "color": Color("c77dff"), "desc": "K: hit all around you"},
	"bolt": {"name": "MAGIC BOLT", "key": "L", "cd": 2.5, "price": 50, "color": Color("ff9a3d"), "desc": "L: exploding bolt"},
	"magnet": {"name": "COIN MAGNET", "price": 30, "color": Color("ffd23f"), "desc": "Grab coins nearby"},
	"swift": {"name": "SWIFT BOOTS", "price": 35, "color": Color("7dffb0"), "desc": "Move faster"},
	"vampire": {"name": "LIFESTEAL", "price": 60, "color": Color("ff5a6e"), "desc": "Heal every 8 kills"},
}
const ITEMS := {
	"potion": {"name": "HEALTH POTION", "tex": "flask_red", "price": 15, "desc": "Restore 1 heart"},
	"elixir": {"name": "HEART ELIXIR", "tex": "flask_big_red", "price": 60, "desc": "+1 max heart"},
	"ward": {"name": "WARD POTION", "tex": "flask_blue", "price": 20, "desc": "Start next floor shielded"},
	"lucky": {"name": "LUCKY BREW", "tex": "flask_yellow", "price": 25, "desc": "Double gold next floor"},
	"bomb": {"name": "BOMB", "tex": "", "price": 12, "desc": "B: drop a bomb"},
}

var PALETTES := {
	"fire": {
		"name": "FIRE",
		"bg": Color("140808"), "floor_a": Color("3b211d"), "floor_b": Color("341c19"),
		"wall": Color("7a4332"), "wall_top": Color("a05a3f"), "wall_dark": Color("2e1611"),
		"accent": Color("ff8a3d"), "hazard": Color("ff6a1f"), "pit": Color("260a05"),
		"panel": Color("241210"), "panel_hi": Color("4a231a"), "text": Color("ffe9d6"),
		"hero": "res://anim/knight_m_idle_anim_f0.png", "hero_anim": "knight_m", "slime": "res://anim/swampy_anim_f0.png", "slime_anim": "swampy",
		"goblin": "res://anim/goblin_idle_anim_f0.png", "goo": Color("8fd94a"), "goblin_goo": Color("4f9a5a"),
	},
	"ice": {
		"name": "ICE",
		"bg": Color("060f1a"), "floor_a": Color("1d3348"), "floor_b": Color("192c40"),
		"wall": Color("3f729a"), "wall_top": Color("62a3cf"), "wall_dark": Color("12283b"),
		"accent": Color("5cd6ff"), "hazard": Color("8af0ff"), "pit": Color("04121f"),
		"panel": Color("0d1c2c"), "panel_hi": Color("1c3d5c"), "text": Color("e2f4ff"),
		"hero": "res://anim/knight_f_idle_anim_f0.png", "hero_anim": "knight_f", "slime": "res://anim/muddy_anim_f0.png", "slime_anim": "muddy",
		"goblin": "res://anim/goblin_idle_anim_f0.png", "goo": Color("9a7464"), "goblin_goo": Color("4f9a5a"),
	},
}

var POWER_COLORS := {
	"heart": Color("ff5a6e"), "shield": Color("7d95ff"), "haste": Color("ffd23f"),
	"freeze": Color("aef0ff"), "fury": Color("c77dff"),
}
var POWER_NAMES := {
	"heart": "+1 HEART", "shield": "SHIELD", "haste": "HASTE", "freeze": "FREEZE", "fury": "FURY",
}

var _used_cache := {}
var _art_cache := {}
var _stone_cache := {}
var _tint_shader: Shader


func _ready() -> void:
	randomize()
	_setup_input()
	_load()
	process_mode = Node.PROCESS_MODE_ALWAYS
	_music = AudioStreamPlayer.new()
	_music.volume_db = -12.0
	add_child(_music)
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)
	_fade = ColorRect.new()
	_fade.color = Color.BLACK
	_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fade.modulate.a = 0.0
	layer.add_child(_fade)
	get_tree().node_added.connect(_on_node_added)


var _sfx := {}
var _frames_cache := {}


func sprite_frames(anims: Dictionary) -> SpriteFrames:
	var key := str(anims)
	if not _frames_cache.has(key):
		var sf := SpriteFrames.new()
		sf.remove_animation("default")
		for anim in anims:
			sf.add_animation(anim)
			sf.set_animation_speed(anim, 12.0 if anim == "run" else 7.0)
			sf.set_animation_loop(anim, true)
			var i := 0
			while ResourceLoader.exists("res://anim/%s_f%d.png" % [anims[anim], i]):
				sf.add_frame(anim, load("res://anim/%s_f%d.png" % [anims[anim], i]))
				i += 1
		_frames_cache[key] = sf
	return _frames_cache[key]
var _music: AudioStreamPlayer
var _fade: ColorRect
var _fading := false
var story_seen := {}


func _on_node_added(n: Node) -> void:
	if n is Button:
		n.pressed.connect(sfx.bind("click"))


func sfx(sound: String, vary: bool = false) -> void:
	if not _sfx.has(sound):
		var p := AudioStreamPlayer.new()
		p.stream = load("res://audio/%s.ogg" % sound)
		p.max_polyphony = 4
		add_child(p)
		_sfx[sound] = p
	_sfx[sound].pitch_scale = randf_range(0.9, 1.1) if vary else 1.0
	_sfx[sound].play()


func music(track: String) -> void:
	if track == "":
		_music.stop()
		return
	var stream: AudioStreamOggVorbis = load("res://audio/music_%s.ogg" % track)
	if _music.stream == stream and _music.playing:
		return
	stream.loop = true
	_music.stream = stream
	_music.play()


func go(path: String = "") -> void:
	if _fading:
		return
	_fading = true
	_fade.mouse_filter = Control.MOUSE_FILTER_STOP
	await create_tween().tween_property(_fade, "modulate:a", 1.0, 0.3).finished
	Engine.time_scale = 1.0
	get_tree().paused = false
	if path == "":
		get_tree().reload_current_scene()
	else:
		get_tree().change_scene_to_file(path)
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fading = false
	create_tween().tween_property(_fade, "modulate:a", 0.0, 0.4)


func hitstop(secs: float) -> void:
	Engine.time_scale = 0.05
	await get_tree().create_timer(secs, true, false, true).timeout
	Engine.time_scale = 1.0


func particles(color: Color, amount: int, one_shot: bool, opts: Dictionary = {}) -> CPUParticles2D:
	var p := CPUParticles2D.new()
	p.amount = amount
	p.one_shot = one_shot
	p.explosiveness = opts.get("burst", 1.0 if one_shot else 0.0)
	p.lifetime = opts.get("life", 0.6)
	p.direction = opts.get("dir", Vector2.UP)
	p.spread = opts.get("spread", 180.0)
	var speed: float = opts.get("speed", 90.0)
	p.initial_velocity_min = speed * 0.4
	p.initial_velocity_max = speed
	p.gravity = opts.get("gravity", Vector2(0, 220))
	p.damping_min = opts.get("drag", 0.0)
	p.damping_max = opts.get("drag", 0.0)
	var size: float = opts.get("size", 3.0)
	p.scale_amount_min = max(1.0, size * 0.5)
	p.scale_amount_max = size
	if opts.has("box"):
		p.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
		p.emission_rect_extents = opts["box"]
	elif opts.has("radius"):
		p.emission_shape = CPUParticles2D.EMISSION_SHAPE_SPHERE
		p.emission_sphere_radius = opts["radius"]
	var ramp := Gradient.new()
	ramp.set_color(0, color)
	ramp.set_color(1, Color(color, 0.0))
	p.color_ramp = ramp
	p.emitting = true
	if one_shot:
		p.finished.connect(p.queue_free)
	return p


func pal() -> Dictionary:
	return PALETTES.get(biome, PALETTES["fire"])


func new_run() -> void:
	level = 1
	total_score = 0
	weapon = "sword"
	owned = ["sword"]
	skills = []
	ward = upg("aegis") > 0
	lucky = false
	bombs = 1 + upg("satchel")
	perks = []
	run_kills = 0
	max_hp = START_HP + upg("vigor")
	hp = max_hp
	gold = 20 * upg("purse")
	daily = false
	seed(randi())


func upg(id: String) -> int:
	return int(upgrades.get(id, 0))


func upgrade_cost(id: String) -> int:
	return UPGRADES[id].cost * (upg(id) + 1)


func start_daily() -> void:
	new_run()
	daily = true
	seed(daily_seed())


func daily_seed() -> int:
	return hash(Time.get_date_string_from_system())


func earn_souls(n: int) -> void:
	souls += n
	save()


func wpn() -> Dictionary:
	var w: Dictionary = WEAPONS[weapon].duplicate()
	if "sharp" in perks:
		w.dmg += 1
	if "quick" in perks:
		w.cd *= 0.7
	return w


func element() -> String:
	return "burn" if biome == "fire" else "chill"


func record() -> void:
	best_score = max(best_score, total_score)
	best_level = max(best_level, level)
	if daily:
		daily_best = max(daily_best, total_score)
	save()


func save() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("best", "score", best_score)
	cfg.set_value("best", "level", best_level)
	cfg.set_value("meta", "souls", souls)
	cfg.set_value("meta", "upgrades", upgrades)
	cfg.set_value("daily", Time.get_date_string_from_system(), daily_best)
	cfg.save(SAVE_PATH)


func _load() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		best_score = int(cfg.get_value("best", "score", 0))
		best_level = int(cfg.get_value("best", "level", 0))
		souls = int(cfg.get_value("meta", "souls", 0))
		upgrades = cfg.get_value("meta", "upgrades", {})
		daily_best = int(cfg.get_value("daily", Time.get_date_string_from_system(), 0))


func _setup_input() -> void:
	_action("move_up", [KEY_W, KEY_UP])
	_action("move_down", [KEY_S, KEY_DOWN])
	_action("move_left", [KEY_A, KEY_LEFT])
	_action("move_right", [KEY_D, KEY_RIGHT])
	_action("attack", [KEY_J, KEY_X])
	_action("tether", [KEY_SPACE])
	_action("pause", [KEY_ESCAPE, KEY_P])
	_action("skill_spin", [KEY_K, KEY_C])
	_action("skill_bolt", [KEY_L, KEY_V])
	_action("dodge", [KEY_SHIFT, KEY_I])
	_action("bomb", [KEY_B, KEY_U])


func _action(action: String, keys: Array) -> void:
	if InputMap.has_action(action):
		return
	InputMap.add_action(action)
	for k in keys:
		var ev := InputEventKey.new()
		ev.physical_keycode = k
		InputMap.action_add_event(action, ev)


func art(path: String) -> Texture2D:
	if _art_cache.has(path):
		return _art_cache[path]
	var tex: Texture2D = load(path)
	var img := tex.get_image()
	if img != null and not img.is_empty():
		if img.is_compressed():
			img.decompress()
		img.convert(Image.FORMAT_RGBA8)
		if img.get_pixel(0, 0).a > 0.5:
			_cut_background(img)
			tex = ImageTexture.create_from_image(img)
	_art_cache[path] = tex
	return tex


func _cut_background(img: Image) -> void:
	var w := img.get_width()
	var h := img.get_height()
	var bg := img.get_pixel(0, 0)
	var seen := PackedByteArray()
	seen.resize(w * h)
	var stack: Array[Vector2i] = []
	for x in w:
		stack.append(Vector2i(x, 0))
		stack.append(Vector2i(x, h - 1))
	for y in h:
		stack.append(Vector2i(0, y))
		stack.append(Vector2i(w - 1, y))
	while not stack.is_empty():
		var p: Vector2i = stack.pop_back()
		if p.x < 0 or p.y < 0 or p.x >= w or p.y >= h or seen[p.y * w + p.x] == 1:
			continue
		seen[p.y * w + p.x] = 1
		var c := img.get_pixel(p.x, p.y)
		if abs(c.r - bg.r) + abs(c.g - bg.g) + abs(c.b - bg.b) > 0.2:
			continue
		img.set_pixel(p.x, p.y, Color(0, 0, 0, 0))
		stack.append(p + Vector2i.RIGHT)
		stack.append(p + Vector2i.LEFT)
		stack.append(p + Vector2i.DOWN)
		stack.append(p + Vector2i.UP)

func fit_sprite(sprite: Sprite2D, tex: Texture2D, target_h: float, foot_y: float) -> void:
	var used := used_rect(tex)
	sprite.texture = tex
	sprite.region_enabled = true
	sprite.region_rect = Rect2(used)
	sprite.centered = true
	sprite.rotation = 0.0
	var s: float = target_h / max(1.0, float(used.size.y))
	sprite.scale = Vector2(s, s)
	sprite.position = Vector2(0.0, foot_y - target_h * 0.5)


func used_rect(tex: Texture2D) -> Rect2i:
	if _used_cache.has(tex):
		return _used_cache[tex]
	var used := Rect2i(Vector2i.ZERO, Vector2i(tex.get_size()))
	var img := tex.get_image()
	if img != null:
		if img.is_compressed():
			img.decompress()
		var r := img.get_used_rect()
		if r.size.x > 0 and r.size.y > 0:
			used = r
	_used_cache[tex] = used
	return used


func tint_material(color: Color) -> ShaderMaterial:
	if _tint_shader == null:
		_tint_shader = Shader.new()
		_tint_shader.code = """shader_type canvas_item;
uniform vec4 tint : source_color = vec4(1.0);
void fragment() {
	vec4 c = texture(TEXTURE, UV);
	float l = max(c.r, max(c.g, c.b));
	COLOR = vec4(tint.rgb * (0.35 + l * 0.9), c.a);
}"""
	var m := ShaderMaterial.new()
	m.shader = _tint_shader
	m.set_shader_parameter("tint", color)
	return m


func heart_points(size: float, at: Vector2 = Vector2.ZERO) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in 28:
		var a := TAU * i / 28.0
		var x := 16.0 * pow(sin(a), 3)
		var y := -(13.0 * cos(a) - 5.0 * cos(2 * a) - 2.0 * cos(3 * a) - cos(4 * a))
		pts.append(at + Vector2(x, y - 2.5) * size / 32.0)
	return pts


func box(bg: Color, border: Color, border_w: int, radius: int, pad: int) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(border_w)
	sb.set_corner_radius_all(radius)
	sb.set_content_margin_all(pad)
	return sb


func make_theme() -> Theme:
	var p := pal()
	var accent: Color = p.accent
	var th := Theme.new()
	th.default_font = pixel_font()
	th.default_font_size = 16
	th.set_color("font_color", "Label", p.text)
	th.set_color("font_shadow_color", "Label", Color(0, 0, 0, 0.75))
	th.set_constant("shadow_offset_x", "Label", 2)
	th.set_constant("shadow_offset_y", "Label", 2)
	th.set_constant("line_spacing", "Label", 6)
	th.set_stylebox("panel", "PanelContainer", stone_box("panel", 8))
	th.set_stylebox("normal", "Button", stone_box("button", 4))
	th.set_stylebox("hover", "Button", stone_box("hover", 4))
	th.set_stylebox("pressed", "Button", stone_box("pressed", 4))
	var focus := box(Color(0, 0, 0, 0), accent.lightened(0.4), 3, 0, 12)
	focus.draw_center = false
	th.set_stylebox("focus", "Button", focus)
	th.set_color("font_color", "Button", p.text)
	th.set_color("font_hover_color", "Button", Color.WHITE)
	th.set_color("font_pressed_color", "Button", Color.WHITE)
	th.set_color("font_focus_color", "Button", Color.WHITE)
	th.set_font_size("font_size", "Button", 16)
	return th


func stone_box(kind: String, pad: int) -> StyleBoxTexture:
	var key := biome + kind
	if not _stone_cache.has(key):
		_stone_cache[key] = _stone_texture(kind)
	var sb := StyleBoxTexture.new()
	sb.texture = _stone_cache[key]
	sb.set_texture_margin_all(12)
	sb.axis_stretch_horizontal = StyleBoxTexture.AXIS_STRETCH_MODE_TILE_FIT
	sb.axis_stretch_vertical = StyleBoxTexture.AXIS_STRETCH_MODE_TILE_FIT
	sb.set_content_margin_all(12 + pad)
	return sb


func _stone_texture(kind: String) -> ImageTexture:
	var p := pal()
	var wall: Color = p.wall
	var accent: Color = p.accent
	var fill: Color = p.panel
	var stone := wall.lerp(Color(0.42, 0.42, 0.46), 0.6)
	var pressed := false
	match kind:
		"button":
			fill = p.panel_hi
		"hover":
			fill = (p.panel_hi as Color).lightened(0.12)
			stone = stone.lightened(0.15)
		"pressed":
			fill = accent.darkened(0.5)
			pressed = true
	var light := stone.lightened(0.35)
	var dark := stone.darkened(0.5)
	if pressed:
		var swap := light
		light = dark
		dark = swap
	var edge := Color(0.05, 0.04, 0.04)
	var img := Image.create(16, 16, false, Image.FORMAT_RGBA8)
	for y in 16:
		for x in 16:
			var d: int = min(min(x, y), min(15 - x, 15 - y))
			var c := fill
			if d == 0:
				var corner := (x == 0 or x == 15) and (y == 0 or y == 15)
				c = Color(0, 0, 0, 0) if corner else edge
			elif d == 1:
				var top_left := x == 1 or y == 1
				var bottom_right := x == 14 or y == 14
				c = stone if (top_left and bottom_right) else (light if top_left else dark)
			elif d == 2:
				c = stone.darkened(0.12) if (x * 7 + y * 13) % 5 == 0 else stone
			elif d == 3:
				c = edge
			if (d == 1 or d == 2) and (x == 7 or y == 7):
				c = stone.darkened(0.5)
			img.set_pixel(x, y, c)
	var stud := accent.lerp(Color(0.8, 0.8, 0.8), 0.35)
	for at in [Vector2i(2, 2), Vector2i(13, 2), Vector2i(2, 13), Vector2i(13, 13)]:
		img.set_pixel(at.x, at.y, stud)
	img.resize(48, 48, Image.INTERPOLATE_NEAREST)
	return ImageTexture.create_from_image(img)


func draw_bricks(draw_on: CanvasItem, area: Rect2) -> void:
	var p := pal()
	var base: Color = p.bg
	var mortar := base.darkened(0.45)
	draw_on.draw_rect(area, mortar)
	var row := 0
	var y := area.position.y
	while y < area.end.y:
		var x := area.position.x - (24.0 if row % 2 == 1 else 0.0)
		var col := 0
		while x < area.end.x:
			var shade := 0.05 + 0.03 * float((col * 31 + row * 17) % 4)
			draw_on.draw_rect(Rect2(x, y, 45, 21), base.lightened(shade))
			draw_on.draw_rect(Rect2(x, y, 45, 3), base.lightened(shade + 0.05))
			x += 48.0
			col += 1
		y += 24.0
		row += 1


const GLYPHS := {
	" ": "...../...../...../...../...../...../.....",
	"A": ".###./#...#/#...#/#####/#...#/#...#/#...#",
	"B": "####./#...#/#...#/####./#...#/#...#/####.",
	"C": ".###./#...#/#..../#..../#..../#...#/.###.",
	"D": "####./#...#/#...#/#...#/#...#/#...#/####.",
	"E": "#####/#..../#..../####./#..../#..../#####",
	"F": "#####/#..../#..../####./#..../#..../#....",
	"G": ".###./#...#/#..../#.###/#...#/#...#/.###.",
	"H": "#...#/#...#/#...#/#####/#...#/#...#/#...#",
	"I": ".###./..#../..#../..#../..#../..#../.###.",
	"J": "..###/...#./...#./...#./...#./#..#./.##..",
	"K": "#...#/#..#./#.#../##.../#.#../#..#./#...#",
	"L": "#..../#..../#..../#..../#..../#..../#####",
	"M": "#...#/##.##/#.#.#/#.#.#/#...#/#...#/#...#",
	"N": "#...#/##..#/#.#.#/#..##/#...#/#...#/#...#",
	"O": ".###./#...#/#...#/#...#/#...#/#...#/.###.",
	"P": "####./#...#/#...#/####./#..../#..../#....",
	"Q": ".###./#...#/#...#/#...#/#.#.#/#..#./.##.#",
	"R": "####./#...#/#...#/####./#.#../#..#./#...#",
	"S": ".####/#..../#..../.###./....#/....#/####.",
	"T": "#####/..#../..#../..#../..#../..#../..#..",
	"U": "#...#/#...#/#...#/#...#/#...#/#...#/.###.",
	"V": "#...#/#...#/#...#/#...#/#...#/.#.#./..#..",
	"W": "#...#/#...#/#...#/#.#.#/#.#.#/##.##/#...#",
	"X": "#...#/#...#/.#.#./..#../.#.#./#...#/#...#",
	"Y": "#...#/#...#/.#.#./..#../..#../..#../..#..",
	"Z": "#####/....#/...#./..#../.#.../#..../#####",
	"0": ".###./#...#/#..##/#.#.#/##..#/#...#/.###.",
	"1": "..#../.##../..#../..#../..#../..#../.###.",
	"2": ".###./#...#/....#/...#./..#../.#.../#####",
	"3": "####./....#/....#/.###./....#/....#/####.",
	"4": "...#./..##./.#.#./#..#./#####/...#./...#.",
	"5": "#####/#..../####./....#/....#/#...#/.###.",
	"6": ".###./#..../#..../####./#...#/#...#/.###.",
	"7": "#####/....#/...#./..#../..#../..#../..#..",
	"8": ".###./#...#/#...#/.###./#...#/#...#/.###.",
	"9": ".###./#...#/#...#/.####/....#/....#/.###.",
	".": "...../...../...../...../...../.##../.##..",
	",": "...../...../...../...../..#../..#../.#...",
	"!": "..#../..#../..#../..#../..#../...../..#..",
	"?": ".###./#...#/....#/...#./..#../...../..#..",
	":": "...../.##../.##../...../.##../.##../.....",
	"-": "...../...../...../.###./...../...../.....",
	"+": "...../..#../..#../#####/..#../..#../.....",
	"/": "....#/....#/...#./..#../.#.../#..../#....",
	"'": "..#../..#../...../...../...../...../.....",
	"%": "##..#/##.#./...#./..#../.#.../.#.##/#..##",
	"(": "...#./..#../.#.../.#.../.#.../..#../...#.",
	")": ".#.../..#../...#./...#./...#./..#../.#...",
	"·": "...../...../.##../.##../...../...../.....",
}

var _pixel_font: FontFile


func pixel_font() -> FontFile:
	if _pixel_font != null:
		return _pixel_font
	var keys := GLYPHS.keys()
	var img := Image.create(keys.size() * 6, 8, false, Image.FORMAT_RGBA8)
	img.fill(Color(1, 1, 1, 0))
	var f := FontFile.new()
	f.antialiasing = TextServer.FONT_ANTIALIASING_NONE
	f.fixed_size = 8
	f.fixed_size_scale_mode = TextServer.FIXED_SIZE_SCALE_INTEGER_ONLY
	var size := Vector2i(8, 0)
	f.set_cache_ascent(0, 8, 7.0)
	f.set_cache_descent(0, 8, 2.0)
	for i in keys.size():
		var ch: String = keys[i]
		var rows: PackedStringArray = GLYPHS[ch].split("/")
		for y in 7:
			for x in 5:
				if rows[y][x] == "#":
					img.set_pixel(i * 6 + x, y, Color.WHITE)
	f.set_texture_image(0, size, 0, img)
	for i in keys.size():
		var ch: String = keys[i]
		var codes: Array = [ch.unicode_at(0)]
		if ch.to_lower() != ch:
			codes.append(ch.to_lower().unicode_at(0))
		for code in codes:
			f.set_glyph_advance(0, 8, code, Vector2(4 if ch == " " else 6, 0))
			f.set_glyph_offset(0, size, code, Vector2(0, -7))
			f.set_glyph_size(0, size, code, Vector2(5, 7))
			f.set_glyph_uv_rect(0, size, code, Rect2(i * 6, 0, 5, 7))
			f.set_glyph_texture_idx(0, size, code, 0)
	var fallback: Array[Font] = [ThemeDB.fallback_font]
	f.fallbacks = fallback
	_pixel_font = f
	return f
```

</details>

<details><summary><code>main.gd</code></summary>

```gdscript
extends Node2D

const TILE := 32
const COLS := 25
const ROWS := 13
const DIRS: Array[Vector2i] = [Vector2i.RIGHT, Vector2i.LEFT, Vector2i.DOWN, Vector2i.UP]
const MAP_NAMES := ["Open Field", "The Pillars", "Crossroads", "Four Chambers", "The Gauntlet", "Ruins"]
const POWER_TYPES := ["heart", "shield", "haste", "freeze", "fury"]
const NO_CELL := Vector2i(-1, -1)
const MODIFIERS := {
	"GOLD RUSH": "Every coin is worth double gold",
	"SWARM": "Monsters pour in faster",
	"ELITE FLOOR": "Tougher monsters, bigger rewards",
	"BLESSED": "The old knights left you gifts",
}
const HUD_TOP := 72.0
const HUD_BOTTOM := 40.0

const PlayerScene := preload("res://player.tscn")
const EnemyScene := preload("res://enemy.tscn")
const CoinScene := preload("res://coin.tscn")
const HazardScene := preload("res://hazard.tscn")
const Board := preload("res://board.gd")
const GFX := preload("res://gfx.gd")
const Hud := preload("res://hud.gd")
const Story := preload("res://story.gd")
const Dialogue := preload("res://dialogue.gd")

var grid: Array = []
var hazards := {}
var coins := {}
var powerups := {}
var enemies: Array = []
var dist := {}
var player = null
var portal = null
var portal_cell := NO_CELL
var boss = null

var playing := false
var paused := false
var map_name := ""
var coins_total := 0
var coins_got := 0
var kills := 0
var level_time := 0.0
var freeze_time := 0.0
var enemy_speed := 1.0
var enemy_cap := 4
var tough_chance := 0.0
var goblin_chance := 0.0
var skeleton_chance := 0.0
var orc_chance := 0.0
var modifier := ""
var gold_mult := 1.0
var gold_got := 0
var imp_chance := 0.0
var necro_chance := 0.0
var shaman_chance := 0.0
var elite_chance := 0.0
var traps := {}
var chests := {}
var shots: Array = []
var laststand_used := false
var spawn_every := 7.0
var spawn_timer := 0.0
var power_timer := 12.0
var shake := 0.0
var cam_base := Vector2.ZERO

var world: Node2D
var board: Node2D
var objects: Node2D
var actors: Node2D
var fx_layer: Node2D
var line: Line2D
var cam: Camera2D
var hud


func _ready() -> void:
	get_tree().paused = false
	for c in get_children():
		remove_child(c)
		c.queue_free()

	var p := GameData.pal()
	RenderingServer.set_default_clear_color(p.bg)
	world = Node2D.new()
	add_child(world)
	board = Board.new()
	board.game = self
	world.add_child(board)
	objects = Node2D.new()
	world.add_child(objects)
	line = Line2D.new()
	line.width = 3.0
	line.default_color = p.accent
	line.visible = false
	world.add_child(line)
	actors = Node2D.new()
	actors.y_sort_enabled = true
	world.add_child(actors)
	fx_layer = Node2D.new()
	world.add_child(fx_layer)
	cam = Camera2D.new()
	add_child(cam)
	hud = Hud.new()
	hud.game = self
	add_child(hud)

	if GameData.daily:
		seed(GameData.daily_seed() + GameData.level * 7919)
	_generate()
	if GameData.ward:
		GameData.ward = false
		player.shield = true
	if GameData.lucky:
		GameData.lucky = false
		gold_mult *= 2.0
	_fit_camera()
	get_viewport().size_changed.connect(_fit_camera)
	GameData.music("boss" if is_boss_level() else GameData.biome)
	hud.refresh()
	var base := cam.zoom
	cam.zoom = base * 1.3
	create_tween().tween_property(cam, "zoom", base, 0.9).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	var key: int = GameData.level
	var lines := Story.lines_for(key)
	if not lines.is_empty() and not GameData.story_seen.has(key):
		GameData.story_seen[key] = true
		_dialogue(lines, _begin)
	else:
		_begin()


func is_boss_level() -> bool:
	return GameData.level % Story.BOSS_LEVEL == 0


func _begin() -> void:
	playing = true
	if boss != null:
		GameData.sfx("roar")
		shake = 10.0
		hud.show_banner("LEVEL %d  ·  THE KING'S LAIR" % GameData.level, "Defeat Glob the Slime King!", 2.2)
	else:
		var sub := "Collect all %d coins, then reach the portal" % coins_total
		if modifier != "":
			sub = "%s!  %s" % [modifier, MODIFIERS[modifier]]
			GameData.sfx("unlock")
		hud.show_banner("LEVEL %d  ·  %s" % [GameData.level, map_name], sub, 2.4)


func _dialogue(lines: Array, then: Callable) -> void:
	var d = Dialogue.new()
	add_child(d)
	d.done.connect(then)
	d.start(lines)


func _process(delta: float) -> void:
	if is_instance_valid(player.active_anchor):
		line.visible = true
		line.points = PackedVector2Array([player.active_anchor.position, player.position])
	else:
		line.visible = false

	shake = move_toward(shake, 0.0, delta * 30.0)
	cam.position = cam_base + Vector2(randf_range(-1, 1), randf_range(-1, 1)) * shake

	if playing:
		level_time += delta
		freeze_time = max(0.0, freeze_time - delta)
		_check_contact()
		_run_spawners(delta)
		_update_traps()
		_update_shots(delta)
	hud.refresh()


func cell_to_world(c: Vector2i) -> Vector2:
	return Vector2(c.x * TILE + TILE * 0.5, c.y * TILE + TILE * 0.5)


func is_wall(c: Vector2i) -> bool:
	if c.x < 0 or c.y < 0 or c.x >= COLS or c.y >= ROWS:
		return true
	return grid[c.y][c.x] == 1


func is_hazard(c: Vector2i) -> bool:
	return hazards.has(c)


func enemy_at(c: Vector2i):
	for e in enemies:
		if not e.dead and e.cell == c:
			return e
	return null


func enemy_can_enter(c: Vector2i, me) -> bool:
	if is_wall(c) or hazards.has(c):
		return false
	var other = enemy_at(c)
	return other == null or other == me


func _flood(start: Vector2i, avoid_hazards: bool) -> Dictionary:
	var out := {start: 0}
	var queue: Array = [start]
	var i := 0
	while i < queue.size():
		var c: Vector2i = queue[i]
		i += 1
		for d in DIRS:
			var n: Vector2i = c + d
			if out.has(n) or is_wall(n):
				continue
			if avoid_hazards and hazards.has(n):
				continue
			out[n] = out[c] + 1
			queue.append(n)
	return out


func _occupied(c: Vector2i) -> bool:
	if hazards.has(c) or coins.has(c) or powerups.has(c) or traps.has(c) or chests.has(c) or c == portal_cell:
		return true
	if player != null and (c == player.cell or (player.active_anchor != null and c == player.anchor_cell)):
		return true
	return enemy_at(c) != null


func _pick_cell(field: Dictionary, min_d: int) -> Vector2i:
	var d := min_d
	while d >= 1:
		var options: Array = []
		for c in field:
			if field[c] >= d and not _occupied(c):
				options.append(c)
		if not options.is_empty():
			return options[randi() % options.size()]
		d -= 1
	return NO_CELL


func _generate() -> void:
	var lvl: int = GameData.level
	var kind: int = (lvl - 1) % MAP_NAMES.size() if lvl <= MAP_NAMES.size() else randi() % MAP_NAMES.size()
	map_name = MAP_NAMES[kind]

	var start := NO_CELL
	var reach := {}
	var ok := false
	for attempt in 40:
		_carve(kind)
		start = Vector2i(randi_range(1, COLS - 2), randi_range(1, ROWS - 2))
		if is_wall(start):
			continue
		reach = _flood(start, false)
		if reach.size() >= 130:
			ok = true
			break
	if not ok:
		_carve(0)
		start = Vector2i(1, 1)
		reach = _flood(start, false)
	for y in ROWS:
		for x in COLS:
			if grid[y][x] == 0 and not reach.has(Vector2i(x, y)):
				grid[y][x] = 1
	board.queue_redraw()

	player = PlayerScene.instantiate()
	player.game = self
	player.cell = start
	actors.add_child(player)

	var hazard_n: int = min(3 + lvl, 14)
	for i in hazard_n:
		for attempt in 12:
			var c := _pick_cell(reach, 3)
			if c == NO_CELL:
				break
			hazards[c] = null
			if _flood(start, true).size() == reach.size() - hazards.size():
				break
			hazards.erase(c)
	for c in hazards:
		var h = HazardScene.instantiate()
		h.cell = c
		h.position = cell_to_world(c)
		objects.add_child(h)
		hazards[c] = h
	var field := _flood(start, true)

	portal_cell = _pick_cell(field, 14)
	if portal_cell == NO_CELL:
		portal_cell = _pick_cell(field, 1)
	portal = GFX.new()
	portal.kind = "portal"
	portal.color = GameData.pal().accent
	portal.position = cell_to_world(portal_cell)
	objects.add_child(portal)

	if lvl >= 2:
		var spike_tex: Array = []
		for i in 4:
			spike_tex.append(load("res://anim/floor_spikes_anim_f%d.png" % i))
		for i in min(lvl, 9):
			var c := _pick_cell(field, 3)
			if c == NO_CELL:
				break
			var sp := Sprite2D.new()
			sp.texture = spike_tex[0]
			sp.scale = Vector2(2, 2)
			sp.position = cell_to_world(c)
			sp.set_meta("tex", spike_tex)
			objects.add_child(sp)
			traps[c] = {"node": sp, "offset": randf() * 3.0, "up": false}
	if randf() < 0.5 + 0.05 * lvl:
		_drop_chest(_pick_cell(field, 6))

	coins_total = min(4 + lvl, 12)
	for i in coins_total:
		var c := _pick_cell(field, 2)
		if c == NO_CELL:
			break
		var coin = CoinScene.instantiate()
		coin.cell = c
		coin.position = cell_to_world(c)
		objects.add_child(coin)
		coins[c] = coin
	coins_total = coins.size()
	portal.slots = coins_total

	enemy_cap = min(3 + lvl, 10)
	enemy_speed = max(0.7, 1.0 - 0.03 * (lvl - 1))
	tough_chance = 0.0 if lvl < 3 else min(0.5, 0.15 + 0.05 * (lvl - 3))
	goblin_chance = 0.0 if lvl < 2 else min(0.45, 0.2 + 0.04 * lvl)
	skeleton_chance = 0.0 if lvl < 3 else min(0.35, 0.15 + 0.04 * (lvl - 3))
	orc_chance = 0.0 if lvl < 5 else min(0.25, 0.1 + 0.03 * (lvl - 5))
	spawn_every = max(2.5, 7.5 - 0.5 * lvl)
	imp_chance = 0.0 if lvl < 4 else min(0.12, 0.06 + 0.015 * (lvl - 4))
	necro_chance = 0.0 if lvl < 4 else min(0.2, 0.1 + 0.02 * (lvl - 4))
	shaman_chance = 0.0 if lvl < 6 else min(0.15, 0.08 + 0.02 * (lvl - 6))
	elite_chance = 0.0 if lvl < 4 else min(0.2, 0.05 + 0.015 * lvl)
	if lvl >= 3 and not is_boss_level() and randf() < 0.6:
		modifier = MODIFIERS.keys()[randi() % MODIFIERS.size()]
		match modifier:
			"GOLD RUSH":
				gold_mult = 2.0
			"SWARM":
				enemy_cap += 3
				spawn_every *= 0.6
			"ELITE FLOOR":
				tough_chance += 0.3
				orc_chance += 0.15
				gold_mult = 1.5
	spawn_timer = spawn_every
	for i in min(1 + lvl, 8):
		var c := _pick_cell(field, 7)
		if c != NO_CELL:
			_spawn_enemy(c, 1.2, "goblin" if (i == 0 and lvl >= 2) else "")
	if is_boss_level():
		boss = _spawn_enemy(_pick_cell(field, 9), 1.5, "king")

	if lvl >= 2:
		_spawn_powerup(_pick_cell(field, 4))
	if modifier == "BLESSED":
		for i in 3:
			_spawn_powerup(_pick_cell(field, 3))
	power_timer = randf_range(9.0, 14.0)
	_refresh_dist()


func _carve(kind: int) -> void:
	grid.clear()
	for y in ROWS:
		var row: Array = []
		for x in COLS:
			row.append(1 if (x == 0 or y == 0 or x == COLS - 1 or y == ROWS - 1) else 0)
		grid.append(row)
	var cx := COLS / 2
	var cy := ROWS / 2
	match kind:
		0:
			for i in randi_range(6, 9):
				var c := Vector2i(randi_range(2, COLS - 3), randi_range(2, ROWS - 3))
				_set_wall(c, true)
				if randf() < 0.5:
					_set_wall(c + DIRS[randi() % 4], true)
		1:
			for x in range(4, COLS - 3, 4):
				for y in range(3, ROWS - 2, 3):
					if randf() < 0.15:
						continue
					_set_wall(Vector2i(x, y), true)
					if randf() < 0.35:
						_set_wall(Vector2i(x, y) + DIRS[randi() % 4], true)
		2:
			for x in range(3, COLS - 3):
				_set_wall(Vector2i(x, cy), true)
			for y in range(2, ROWS - 2):
				_set_wall(Vector2i(cx, y), true)
			_set_wall(Vector2i(randi_range(4, cx - 2), cy), false)
			_set_wall(Vector2i(randi_range(cx + 2, COLS - 5), cy), false)
			_set_wall(Vector2i(cx, randi_range(2, cy - 2)), false)
			_set_wall(Vector2i(cx, randi_range(cy + 2, ROWS - 3)), false)
		3:
			for x in range(1, COLS - 1):
				_set_wall(Vector2i(x, cy), true)
			for y in range(1, ROWS - 1):
				_set_wall(Vector2i(cx, y), true)
			for door_x in [randi_range(2, cx - 3), randi_range(cx + 2, COLS - 4)]:
				_set_wall(Vector2i(door_x, cy), false)
				_set_wall(Vector2i(door_x + 1, cy), false)
			_set_wall(Vector2i(cx, randi_range(2, cy - 2)), false)
			_set_wall(Vector2i(cx, randi_range(cy + 2, ROWS - 3)), false)
		4:
			var top := randf() < 0.5
			for x in range(4, COLS - 3, 4):
				var gap: int = randi_range(1, 3) if top else randi_range(ROWS - 5, ROWS - 3)
				for y in range(1, ROWS - 1):
					if y != gap and y != gap + 1:
						_set_wall(Vector2i(x, y), true)
				if randf() < 0.3:
					_set_wall(Vector2i(x, randi_range(1, ROWS - 2)), false)
				top = not top
		5:
			for i in randi_range(8, 11):
				var c := Vector2i(randi_range(2, COLS - 3), randi_range(2, ROWS - 3))
				var d: Vector2i = DIRS[randi() % 4]
				for j in randi_range(2, 4):
					_set_wall(c, true)
					if randf() < 0.25:
						d = DIRS[randi() % 4]
					c += d


func _set_wall(c: Vector2i, solid: bool) -> void:
	if c.x >= 1 and c.y >= 1 and c.x <= COLS - 2 and c.y <= ROWS - 2:
		grid[c.y][c.x] = 1 if solid else 0


func _fit_camera() -> void:
	var vs := get_viewport_rect().size
	var w := float(COLS * TILE)
	var h := float(ROWS * TILE)
	var z: float = clamp(min((vs.x - 24.0) / w, (vs.y - HUD_TOP - HUD_BOTTOM) / h), 0.5, 3.0)
	cam.zoom = Vector2(z, z)
	cam_base = Vector2(w * 0.5, h * 0.5 - (HUD_TOP - HUD_BOTTOM) * 0.5 / z)
	cam.position = cam_base


func _spawn_enemy(c: Vector2i, delay: float, kind: String = ""):
	if kind == "":
		if randf() < shaman_chance:
			kind = "shaman"
		elif randf() < necro_chance:
			kind = "necro"
		elif randf() < imp_chance:
			kind = "imp"
		elif randf() < orc_chance:
			kind = "orc"
		elif randf() < skeleton_chance:
			kind = "skeleton"
		elif randf() < goblin_chance:
			kind = "goblin"
		elif randf() < tough_chance:
			kind = "big"
		else:
			kind = "slime"
	var elite: bool = kind != "king" and kind != "imp" and randf() < elite_chance
	var e = EnemyScene.instantiate()
	e.setup(self, c, kind, delay, elite)
	actors.add_child(e)
	enemies.append(e)
	if elite and playing:
		GameData.sfx("elite")
	if kind == "imp":
		var n := 0
		for d in DIRS:
			if n < 2 and enemy_can_enter(c + d, null) and c + d != player.cell:
				var imp = EnemyScene.instantiate()
				imp.setup(self, c + d, "imp", delay)
				actors.add_child(imp)
				enemies.append(imp)
				n += 1
	return e


func king_summon(at: Vector2i) -> void:
	var n := 0
	for d in DIRS:
		var c: Vector2i = at + d * 2
		if n < 2 and enemies.size() < enemy_cap and enemy_can_enter(c, null) and c != player.cell:
			_spawn_enemy(c, 0.8, "slime")
			_fx("ring", cell_to_world(c), GameData.pal().goo, {"r0": 22.0, "r1": 6.0, "life": 0.8})
			n += 1
	if n > 0:
		GameData.sfx("summon")
		shake = max(shake, 4.0)


func _spawn_powerup(c: Vector2i, forced_type: String = "") -> void:
	if c == NO_CELL:
		return
	var type := forced_type
	if type == "":
		type = POWER_TYPES[randi() % POWER_TYPES.size()]
	var pu = GFX.new()
	pu.kind = "powerup"
	pu.ptype = type
	pu.color = GameData.POWER_COLORS[type]
	pu.position = cell_to_world(c)
	objects.add_child(pu)
	powerups[c] = pu


func _run_spawners(delta: float) -> void:
	spawn_timer -= delta
	if spawn_timer <= 0.0:
		spawn_timer = spawn_every
		if enemies.size() < enemy_cap:
			var c := _pick_cell(dist, 6)
			if c != NO_CELL:
				_spawn_enemy(c, 1.0)
				_fx("ring", cell_to_world(c), Color(1, 0.3, 0.3), {"r0": 22.0, "r1": 6.0, "life": 0.9})
	power_timer -= delta
	if power_timer <= 0.0:
		power_timer = randf_range(11.0, 17.0)
		if powerups.size() < 2:
			_spawn_powerup(_pick_cell(dist, 3))


func player_cell_changed() -> void:
	_refresh_dist()


func _refresh_dist() -> void:
	dist = _flood(player.cell, true)


func _check_contact() -> void:
	if freeze_time > 0.0:
		return
	for e in enemies.duplicate():
		if e.dead or e.spawn_t > 0.0:
			continue
		if e.position.distance_to(player.position) < (26.0 if e.kind == "king" else 18.0):
			if player.take_damage(1):
				e.shove_from(player.cell)
				if "thorns" in GameData.perks:
					e.hit(1, Vector2i.ZERO)


func player_arrived() -> void:
	if not playing:
		return
	var c: Vector2i = player.cell
	if hazards.has(c):
		GameData.sfx("spikes")
		burst(player.position, GameData.pal().hazard, 12, {"speed": 120.0})
		player.take_damage(1)
		_fx("burst", player.position, GameData.pal().hazard, {"r1": 26.0, "life": 0.3})
		if player.alive:
			player.bounce_back()
		return
	if chests.has(c):
		_open_chest(c)
	_collect_coin(c)
	if "magnet" in GameData.skills:
		for d in DIRS:
			_collect_coin(c + d)
	if powerups.has(c):
		_take_powerup(c)
	if c == portal_cell:
		if portal.open:
			_level_clear()
		else:
			float_text(player.position, "Defeat the king first" if boss != null else "Collect all coins first", Color.WHITE)


func _collect_coin(c: Vector2i) -> void:
	if not coins.has(c):
		return
	var coin = coins[c]
	coins.erase(c)
	if c != player.cell:
		var tw: Tween = coin.create_tween()
		tw.tween_property(coin, "position", player.position, 0.12)
		tw.tween_callback(coin.collect)
	else:
		coin.collect()
	GameData.sfx("coin", true)
	burst(player.position + Vector2(0, -6), Color(1, 0.86, 0.3), 10, {"speed": 110.0, "size": 2.5, "life": 0.5})
	_fx("spark", player.position + Vector2(0, -10), Color(1, 0.9, 0.4), {"r1": 12.0, "life": 0.25})
	coins_got += 1
	add_score(10, player.position)
	add_gold(3, player.position)
	portal.light_rune()
	if coins_got < coins_total:
		GameData.sfx("rune", true)
		_fx("ring", portal.position, GameData.pal().accent, {"r1": 26.0, "life": 0.4})
	if player.add_charge():
		float_text(player.position + Vector2(0, -14), "BLAST READY!", Color(1, 0.88, 0.35))
	if coins_got >= coins_total and boss == null:
		_open_portal("PORTAL OPEN!")


func add_gold(n: int, at: Vector2) -> void:
	n = int(round(n * gold_mult * (1.5 if "greed" in GameData.perks else 1.0)))
	GameData.gold += n
	gold_got += n
	float_text(at + Vector2(0, 12), "+%d G" % n, Color(1, 0.78, 0.2))


func _open_portal(title: String) -> void:
	if portal.open:
		return
	portal.open = true
	GameData.sfx("portal")
	GameData.sfx("warp")
	shake = max(shake, 5.0)
	var accent: Color = GameData.pal().accent
	_fx("ring", portal.position, accent, {"r1": 90.0, "life": 0.7})
	_fx("flash", portal.position, Color.WHITE, {"r1": 40.0, "life": 0.35})
	burst(portal.position, accent, 30, {"speed": 220.0, "gravity": Vector2.ZERO, "drag": 200.0, "size": 3.5})
	var swirl := GameData.particles(accent, 24, false, {"life": 0.9, "speed": 0.0, "gravity": Vector2.ZERO, "radius": 30.0, "size": 2.0})
	swirl.radial_accel_min = -90.0
	swirl.radial_accel_max = -60.0
	swirl.tangential_accel_min = 60.0
	swirl.tangential_accel_max = 90.0
	swirl.position = portal.position
	objects.add_child(swirl)
	hud.show_banner(title, "Get to the exit", 1.6)


func _take_powerup(c: Vector2i) -> void:
	var pu = powerups[c]
	var type: String = pu.ptype
	powerups.erase(c)
	pu.queue_free()
	GameData.sfx({"heart": "heal", "haste": "haste"}.get(type, "powerup"))
	burst(player.position, GameData.POWER_COLORS[type], 16, {"speed": 140.0, "gravity": Vector2.ZERO, "drag": 120.0})
	match type:
		"heart":
			if GameData.hp < GameData.max_hp:
				GameData.hp += 1
			elif GameData.max_hp < GameData.HP_CAP:
				GameData.max_hp += 1
				GameData.hp += 1
			else:
				add_score(100, player.position)
		"shield":
			player.shield = true
		"haste":
			player.haste = 8.0
		"freeze":
			freeze_time = 5.0
		"fury":
			player.fury = 8.0
	var col: Color = GameData.POWER_COLORS[type]
	_fx("ring", player.position, col, {"r1": 40.0, "life": 0.4})
	float_text(player.position, GameData.POWER_NAMES[type], col)


func player_attack(cells: Array, dmg: int, dir: Vector2i, all_round: bool, col: Color = Color.WHITE) -> void:
	var w := GameData.wpn()
	GameData.sfx(w.sound, true)
	if all_round and col == Color.WHITE:
		col = GameData.POWER_COLORS["fury"]
	if all_round or dir.y != 0:
		_fx("slash", player.position + Vector2(0, -4), col, {"life": 0.16, "dir": Vector2(dir), "full": all_round})
	if GameData.weapon == "hammer" and not all_round:
		var at: Vector2 = cell_to_world(player.cell + dir)
		_fx("shock", at, Color(1, 0.9, 0.7), {"r1": 40.0, "life": 0.4})
		burst(at + Vector2(0, 10), Color(0.7, 0.6, 0.5), 12, {"speed": 120.0, "size": 3.0})
		shake = max(shake, 6.0)
	for sh in shots.duplicate():
		if Vector2i((sh.node.position / TILE).floor()) in cells:
			_pop_shot(sh)
			float_text(sh.node.position, "PARRY!", Color(0.8, 0.6, 1))
	var statuses: Array = []
	if "elemental" in GameData.perks:
		statuses.append(GameData.element())
	if "venom" in GameData.perks:
		statuses.append("poison")
	for e in enemies.duplicate():
		if e.dead:
			continue
		for c in cells:
			if e.cell == c or e.position.distance_to(cell_to_world(c)) < 14.0:
				for st in statuses:
					e.apply_status(st)
				var knock := dir
				if knock == Vector2i.ZERO:
					var dv: Vector2i = e.cell - player.cell
					if dv != Vector2i.ZERO:
						knock = Vector2i(signi(dv.x), 0) if abs(dv.x) >= abs(dv.y) else Vector2i(0, signi(dv.y))
				e.hit(dmg, knock)
				shake = max(shake, 2.0)
				break


func player_spin() -> void:
	var cells: Array = [player.cell]
	for dx in [-1, 0, 1]:
		for dy in [-1, 0, 1]:
			if dx != 0 or dy != 0:
				cells.append(player.cell + Vector2i(dx, dy))
	var col: Color = GameData.SKILLS.spin.color
	GameData.sfx("spin")
	_fx("ring", player.position, col, {"r1": 50.0, "life": 0.35})
	burst(player.position, col, 18, {"speed": 160.0, "gravity": Vector2.ZERO, "drag": 200.0})
	player_attack(cells, GameData.wpn().dmg + 1, Vector2i.ZERO, true, col)


func cast_bolt(d: Vector2i) -> void:
	GameData.sfx("bolt")
	var c: Vector2i = player.cell
	for i in 12:
		var n := c + d
		if is_wall(n):
			break
		c = n
		if enemy_at(c) != null:
			break
	var col := Color("ff9a3d") if GameData.biome == "fire" else Color("7fe0ff")
	var b = GFX.new()
	b.kind = "bolt"
	b.color = col
	b.dir = Vector2(d)
	b.position = player.position + Vector2(0, -6)
	fx_layer.add_child(b)
	var end := cell_to_world(c) + Vector2(0, -6)
	var tw: Tween = b.create_tween()
	tw.tween_property(b, "position", end, max(0.05, b.position.distance_to(end) / 560.0))
	tw.tween_callback(func():
		b.queue_free()
		_bolt_explode(c, col))


func _bolt_explode(c: Vector2i, col: Color) -> void:
	var pos := cell_to_world(c)
	GameData.sfx("bolt_hit", true)
	_fx("explosion", pos, col, {"r1": 30.0, "r0": randf() * TAU, "life": 0.45})
	burst(pos, col, 20, {"speed": 200.0, "gravity": Vector2.ZERO, "drag": 250.0, "size": 3.5})
	shake = max(shake, 5.0)
	for e in enemies.duplicate():
		if e.dead:
			continue
		var dv: Vector2i = e.cell - c
		if abs(dv.x) <= 1 and abs(dv.y) <= 1:
			var knock := Vector2i.ZERO
			if dv != Vector2i.ZERO:
				knock = Vector2i(signi(dv.x), 0) if abs(dv.x) >= abs(dv.y) else Vector2i(0, signi(dv.y))
			e.hit(2, knock)
			e.apply_status(GameData.element())


func place_bomb(c: Vector2i) -> void:
	GameData.bombs -= 1
	GameData.sfx("fuse")
	var b = GFX.new()
	b.kind = "bomb"
	b.position = cell_to_world(c)
	objects.add_child(b)
	b.scale = Vector2(0.3, 0.3)
	b.create_tween().tween_property(b, "scale", Vector2.ONE, 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	get_tree().create_timer(1.6).timeout.connect(func():
		if is_instance_valid(b):
			b.queue_free()
			_bomb_explode(c))


func _bomb_explode(c: Vector2i) -> void:
	var r := 2 if "bomber" in GameData.perks else 1
	var pos := cell_to_world(c)
	GameData.sfx("bomb")
	_fx("explosion", pos, Color(1, 0.55, 0.2), {"r1": 34.0 * r + 10.0, "r0": randf() * TAU, "life": 0.55})
	_fx("splat", pos + Vector2(0, 6), Color(0.1, 0.08, 0.08), {"r1": 14.0 * r, "r0": randf() * TAU, "life": 6.0}, true)
	burst(pos, Color(1, 0.7, 0.3), 40, {"speed": 300.0, "gravity": Vector2.ZERO, "drag": 300.0, "size": 4.5})
	shake = 10.0
	GameData.hitstop(0.05)
	for e in enemies.duplicate():
		if not e.dead and abs(e.cell.x - c.x) <= r and abs(e.cell.y - c.y) <= r:
			e.hit(3, Vector2i.ZERO)
			e.apply_status(GameData.element())
	if abs(player.cell.x - c.x) <= r and abs(player.cell.y - c.y) <= r:
		player.take_damage(1)


func enemy_shot(from: Vector2, dir: Vector2) -> void:
	GameData.sfx("shoot", true)
	var o = GFX.new()
	o.kind = "orb"
	o.color = Color(0.75, 0.4, 1.0)
	o.position = from
	fx_layer.add_child(o)
	shots.append({"node": o, "dir": dir})


func _update_shots(delta: float) -> void:
	for sh in shots.duplicate():
		var o = sh.node
		o.position += sh.dir * 190.0 * delta
		var c := Vector2i((o.position / TILE).floor())
		if is_wall(c):
			_pop_shot(sh)
		elif o.position.distance_to(player.position + Vector2(0, -6)) < 14.0 and player.take_damage(1):
			_pop_shot(sh)


func _pop_shot(sh: Dictionary) -> void:
	shots.erase(sh)
	burst(sh.node.position, sh.node.color, 8, {"speed": 90.0, "gravity": Vector2.ZERO, "drag": 120.0})
	sh.node.queue_free()


func shaman_heal(shaman) -> void:
	var healed := false
	for o in enemies:
		if o != shaman and not o.dead and o.hp < o.max_hp and abs(o.cell.x - shaman.cell.x) <= 3 and abs(o.cell.y - shaman.cell.y) <= 3:
			o.hp += 1
			healed = true
			_fx("ring", o.position, Color(0.4, 1, 0.5), {"r1": 22.0, "r0": 6.0, "life": 0.5})
			float_text(o.position, "+1", Color(0.4, 1, 0.5))
	if healed:
		GameData.sfx("shaman", true)
		_fx("ring", shaman.position, Color(0.4, 1, 0.5), {"r1": 3.0 * TILE, "life": 0.6})


func telegraph(cells: Array, delay: float, dmg: int) -> void:
	var red := Color(1, 0.2, 0.2)
	var good: Array = []
	for c in cells:
		if not is_wall(c):
			good.append(c)
			_fx("warn", cell_to_world(c), red, {"life": delay}, true)
	GameData.sfx("trap")
	get_tree().create_timer(delay).timeout.connect(func():
		if not playing:
			return
		GameData.sfx("slam")
		shake = max(shake, 8.0)
		for c in good:
			_fx("explosion", cell_to_world(c), GameData.pal().goo, {"r1": 16.0, "r0": randf() * TAU, "life": 0.35})
		if player.cell in good:
			player.take_damage(dmg))


func slime_rain() -> void:
	var cells: Array = [player.cell]
	for i in 6:
		var c: Vector2i = player.cell + Vector2i(randi_range(-3, 3), randi_range(-3, 3))
		if not c in cells:
			cells.append(c)
	telegraph(cells, 1.0, 1)


func boss_enraged() -> void:
	GameData.sfx("roar")
	shake = 12.0
	burst(boss.position, Color(1, 0.4, 0.2), 40, {"speed": 260.0, "size": 4.0})
	_fx("ring", boss.position, Color(1, 0.3, 0.2), {"r1": 120.0, "life": 0.7})
	hud.show_banner("GLOB IS ENRAGED!", "Phase 2: dodge the red tiles!", 2.0)


func _update_traps() -> void:
	for c in traps:
		var tr: Dictionary = traps[c]
		var ph: float = fmod(level_time + tr.offset, 3.0)
		var f := 0 if ph < 1.8 else (1 if ph < 2.25 else (2 if ph < 2.35 else 3))
		var tex: Array = tr.node.get_meta("tex")
		tr.node.texture = tex[f]
		var up := f >= 2
		if up and not tr.up:
			if player.position.distance_to(tr.node.position) < 6 * TILE:
				GameData.sfx("trap", true)
			var e = enemy_at(c)
			if e != null:
				e.hit(1, Vector2i.ZERO)
		tr.up = up
		if up and player.cell == c and not player.is_moving:
			if player.take_damage(1):
				burst(player.position, Color(0.8, 0.8, 0.85), 10, {"speed": 120.0})


func _drop_chest(c: Vector2i) -> void:
	if c == NO_CELL or chests.has(c) or hazards.has(c) or is_wall(c):
		return
	var ch := Sprite2D.new()
	ch.texture = load("res://anim/chest_full_open_anim_f0.png")
	ch.scale = Vector2(2, 2)
	ch.position = cell_to_world(c) + Vector2(0, -2)
	objects.add_child(ch)
	chests[c] = ch
	ch.scale = Vector2(0.5, 3.0)
	ch.create_tween().tween_property(ch, "scale", Vector2(2, 2), 0.35).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _open_chest(c: Vector2i) -> void:
	var ch: Sprite2D = chests[c]
	chests.erase(c)
	GameData.sfx("chest")
	var tw := ch.create_tween()
	for f in [1, 2]:
		tw.tween_interval(0.08)
		tw.tween_callback(func(): ch.texture = load("res://anim/chest_full_open_anim_f%d.png" % f))
	tw.tween_interval(0.6)
	tw.tween_property(ch, "modulate:a", 0.0, 0.4)
	tw.tween_callback(ch.queue_free)
	burst(ch.position, Color(1, 0.85, 0.3), 24, {"speed": 200.0, "size": 3.5})
	_fx("spark", ch.position + Vector2(0, -10), Color(1, 0.95, 0.6), {"r1": 22.0, "life": 0.35})
	match ["gold", "gold", "bomb", "heal", "power"][randi() % 5]:
		"gold":
			add_gold(randi_range(10, 20), ch.position)
		"bomb":
			GameData.bombs += 1
			float_text(ch.position + Vector2(0, -12), "+1 BOMB", Color(1, 0.6, 0.3))
		"heal":
			if GameData.hp < GameData.max_hp:
				GameData.hp += 1
				GameData.sfx("heal")
				float_text(ch.position + Vector2(0, -12), "+1 HEART", Color("ff5a6e"))
			else:
				add_gold(15, ch.position)
		"power":
			for d in DIRS:
				if not is_wall(c + d) and not _occupied(c + d):
					_spawn_powerup(c + d)
					break


func tether_strike(from_pos: Vector2, to_pos: Vector2, from_cell: Vector2i, to_cell: Vector2i, overcharged: bool) -> void:
	GameData.sfx("explosion" if overcharged else "zip")
	burst(to_pos, GameData.pal().accent, 10, {"speed": 100.0, "gravity": Vector2.ZERO, "drag": 150.0})
	var accent: Color = GameData.pal().accent
	var swapped = enemy_at(to_cell)
	for e in enemies.duplicate():
		if e.dead or e == swapped:
			continue
		var near := Geometry2D.get_closest_point_to_segment(e.position, from_pos, to_pos)
		if e.position.distance_to(near) < 18.0:
			e.hit(1, Vector2i.ZERO)
	if swapped != null:
		swapped.relocate(from_cell)
	_fx("ring", to_pos, accent, {"r1": 30.0, "life": 0.3})
	if overcharged:
		var gold := Color(1, 0.85, 0.3)
		for pos in [from_pos, to_pos]:
			_fx("ring", pos, gold, {"r1": 2.6 * TILE, "life": 0.45})
			burst(pos, gold, 30, {"speed": 260.0, "gravity": Vector2.ZERO, "drag": 300.0, "size": 4.0})
			for e in enemies.duplicate():
				if not e.dead and e != swapped and e.position.distance_to(pos) <= 2.6 * TILE:
					e.hit(3, Vector2i.ZERO)
		shake = 8.0
		GameData.hitstop(0.08)


func enemy_killed(e, by_hazard: bool) -> void:
	kills += 1
	GameData.run_kills += 1
	if e.elite:
		_drop_chest(e.cell)
		add_gold(10, e.position)
	var p := GameData.pal()
	var goo: Color = p.goblin_goo if e.kind == "goblin" else p.goo
	if e.kind == "king":
		goo = Color(1, 0.85, 0.3)
	GameData.sfx({"goblin": "goblin", "king": "explosion", "skeleton": "bones", "orc": "orc", "shaman": "orc", "imp": "goblin", "necro": "bones"}.get(e.kind, "slime"), true)
	if e.kind == "skeleton":
		goo = Color(0.9, 0.88, 0.8)
	elif e.kind == "orc":
		goo = Color(0.45, 0.7, 0.3)
	_fx("explosion", e.position, goo, {"r1": 40.0 if e.kind == "king" else 18.0, "r0": randf() * TAU, "life": 0.35})
	burst(e.position, goo, 40 if e.kind == "king" else 14, {"speed": 320.0 if e.kind == "king" else 150.0, "size": 4.0})
	_fx("splat", e.position + Vector2(0, 8), goo, {"r1": 22.0 if e.kind == "king" else 9.0, "r0": randf() * TAU, "life": 5.0}, true)
	GameData.hitstop(0.25 if e.kind == "king" else 0.04)
	if e == boss:
		boss = null
		shake = 14.0
		GameData.sfx("roar")
		for i in 12:
			burst(e.position + Vector2(randf_range(-30, 30), randf_range(-30, 10)), Color(1, 0.85, 0.3), 6, {"speed": 200.0})
		_open_portal("GLOB IS DEFEATED!")
	add_gold({"slime": 1, "big": 2, "goblin": 2, "skeleton": 2, "orc": 4, "king": 30, "necro": 3, "shaman": 3, "imp": 1}.get(e.kind, 1), e.position)
	if "vampire" in GameData.skills and kills % 8 == 0 and GameData.hp < GameData.max_hp:
		GameData.hp += 1
		GameData.sfx("heal")
		_fx("ring", player.position, Color("ff5a6e"), {"r1": 34.0, "life": 0.4})
		float_text(player.position, "LIFESTEAL +1", Color("ff5a6e"))
	var pts := 50 if by_hazard else 25
	if e.kind != "slime":
		pts += 25
	add_score(pts, e.position)
	_fx("burst", e.position, GameData.pal().hazard if by_hazard else Color.WHITE, {"r1": 24.0, "life": 0.3})
	if not by_hazard and randf() < 0.15 and powerups.size() < 3 and not _occupied(e.cell):
		_spawn_powerup(e.cell)


func add_score(points: int, at: Vector2) -> void:
	GameData.total_score += points
	float_text(at, "+%d" % points, Color(1, 0.9, 0.4))


func on_player_hurt() -> void:
	GameData.sfx("hurt")
	GameData.hitstop(0.06)
	burst(player.position, Color(1, 0.3, 0.3), 12, {"speed": 140.0})
	shake = 7.0
	_fx("ring", player.position, Color(1, 0.25, 0.25), {"r1": 36.0, "life": 0.35})


func on_shield_break() -> void:
	GameData.sfx("shield_break")
	burst(player.position + Vector2(0, -6), GameData.POWER_COLORS["shield"], 18, {"speed": 180.0, "size": 3.5})
	shake = 4.0
	_fx("ring", player.position, GameData.POWER_COLORS["shield"], {"r1": 44.0, "life": 0.4})
	float_text(player.position, "BLOCKED", GameData.POWER_COLORS["shield"])


func _level_clear() -> void:
	playing = false
	var lvl: int = GameData.level
	var bonus: int = 100 * lvl + max(0, 60 - int(level_time)) * 2
	GameData.total_score += bonus
	var gold_bonus: int = 5 + 2 * lvl
	GameData.gold += gold_bonus
	gold_got += gold_bonus
	GameData.record()
	GameData.music("")
	GameData.sfx("victory")
	_fx("ring", player.position, GameData.pal().accent, {"r1": 90.0, "life": 0.6})
	burst(portal.position, GameData.pal().accent, 30, {"speed": 180.0, "gravity": Vector2(0, -80)})
	player.enter_portal(portal.position)
	get_tree().create_timer(0.45).timeout.connect(func():
		GameData.sfx("warp")
		_fx("flash", portal.position, Color.WHITE, {"r1": 70.0, "life": 0.5})
		burst(portal.position, Color.WHITE, 24, {"speed": 260.0, "gravity": Vector2.ZERO, "drag": 300.0}))
	var body := "Coins  %d / %d\nEnemies defeated  %d\nTime  %d s\nClear bonus  +%d\nGold earned  +%d\n\nScore  %d" % [
		coins_got, coins_total, kills, int(level_time), bonus, gold_got, GameData.total_score]
	if lvl == Story.BOSS_LEVEL and not GameData.story_seen.has("ending"):
		GameData.story_seen["ending"] = true
		await get_tree().create_timer(1.2).timeout
		GameData.music("story")
		_dialogue(Story.lines_for("ending"), func():
			var realm := "EMBERHOLD" if GameData.biome == "fire" else "FROSTHOLD"
			GameData.earn_souls(15)
			hud.show_overlay("THE END", "%s is saved!\n\nScore  %d\nSouls earned  +15\n\nThanks for playing!" % [realm, GameData.total_score],
				[["Endless Mode", _next_level], ["Main Menu", _to_menu]]))
		return
	await get_tree().create_timer(0.6).timeout
	var buttons: Array = []
	for id in _perk_choices():
		var pk: Dictionary = GameData.PERKS[id]
		buttons.append(["%s  -  %s" % [pk.name, pk.desc], _pick_perk.bind(id)])
	buttons.append(["Main Menu", _to_menu])
	hud.show_overlay("LEVEL %d CLEAR!" % lvl, body + "\n\nPick a perk, then visit the shop", buttons)


func _perk_choices() -> Array:
	var pool: Array = []
	for id in GameData.PERKS:
		if id == "tough":
			if GameData.max_hp < GameData.HP_CAP:
				pool.append(id)
		elif not id in GameData.perks:
			pool.append(id)
	pool.shuffle()
	return pool.slice(0, 3)


func _pick_perk(id: String) -> void:
	GameData.perks.append(id)
	GameData.sfx("unlock")
	match id:
		"tough":
			GameData.max_hp += 1
			GameData.hp += 1
		"bomber":
			GameData.bombs += 3
	_next_level()


func game_over() -> void:
	playing = false
	GameData.music("")
	GameData.sfx("game_over")
	GameData.record()
	player.die_anim()
	burst(player.position, Color(1, 0.3, 0.3), 30, {"speed": 200.0, "size": 4.0})
	await get_tree().create_timer(1.1).timeout
	var souls: int = GameData.level * 2 + GameData.run_kills / 4
	GameData.earn_souls(souls)
	var body := "You reached level %d\n\nScore  %d\nBest  %d\n\nSouls earned  +%d\nSpend souls on permanent upgrades in the menu" % [GameData.level, GameData.total_score, GameData.best_score, souls]
	if GameData.daily:
		body += "\n\nDaily best today  %d" % GameData.daily_best
	hud.show_overlay("GAME OVER", body, [["Try Again", _restart_run], ["Main Menu", _to_menu]])


func toggle_pause() -> void:
	if not playing:
		return
	paused = not paused
	get_tree().paused = paused
	if paused:
		hud.show_overlay("PAUSED", "", [["Resume", toggle_pause], ["Restart Run", _restart_run], ["Main Menu", _to_menu]])
	else:
		hud.hide_overlay()


func _next_level() -> void:
	GameData.level += 1
	GameData.hp = min(GameData.max_hp, GameData.hp + 1)
	GameData.go("res://shop.tscn")


func _restart_run() -> void:
	if GameData.daily:
		GameData.start_daily()
	else:
		GameData.new_run()
	GameData.go()


func _to_menu() -> void:
	GameData.go("res://menu.tscn")


func burst(pos: Vector2, color: Color, amount: int, opts: Dictionary = {}) -> void:
	var p := GameData.particles(color, amount, true, opts)
	p.position = pos
	fx_layer.add_child(p)


func _fx(kind: String, pos: Vector2, color: Color, opts: Dictionary = {}, under: bool = false) -> void:
	var g = GFX.new()
	g.kind = kind
	g.color = color
	for k in opts:
		g.set(k, opts[k])
	g.position = pos
	(objects if under else fx_layer).add_child(g)


func float_text(pos: Vector2, text: String, color: Color) -> void:
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.custom_minimum_size = Vector2(200, 0)
	l.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	l.add_theme_font_override("font", GameData.pixel_font())
	l.add_theme_font_size_override("font_size", 8)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	l.add_theme_constant_override("shadow_offset_x", 1)
	l.add_theme_constant_override("shadow_offset_y", 1)
	l.position = pos + Vector2(-100, -42)
	fx_layer.add_child(l)
	var tw := l.create_tween().set_parallel(true)
	tw.tween_property(l, "position:y", l.position.y - 22.0, 0.8)
	tw.tween_property(l, "modulate:a", 0.0, 0.5).set_delay(0.3)
	tw.chain().tween_callback(l.queue_free)
```

</details>

<details><summary><code>story.gd</code></summary>

```gdscript
extends RefCounted

const BOSS_LEVEL := 8

const SPEAKERS := {
	"narrator": "",
	"hero": "ROOK",
	"goblin": "GOBLIN",
	"king": "GLOB THE SLIME KING",
}

const LINES := {
	1: [
		["narrator", "Long ago, the Keep of {realm} was guarded by the Tether Knights."],
		["narrator", "Their anchors let them snap back through space in the blink of an eye."],
		["narrator", "Then Glob the Slime King oozed up from the deep, swallowed the Keep's gold and sealed every gate."],
		["narrator", "Only one knight is left."],
		["hero", "Rook, reporting for duty. Eight floors down, one Slime King. Easy."],
		["narrator", "Grab every gate-coin to wake the portal. Space drops your anchor. Press it again to zip back!"],
	],
	2: [
		["goblin", "Oi! Glob pays us in gold to guard these halls. Turn back, tin can!"],
		["hero", "Goblins too? They charge in straight lines. I can use that."],
	],
	3: [
		["hero", "These slimes keep getting bigger. Glob must be feeding them the gold."],
		["narrator", "Big slimes take two hits. Knock them into the pits for extra points."],
		["hero", "And skeletons. Fast ones. Good thing the wizard sells sharper swords."],
	],
	4: [
		["hero", "Four floors down. The air is getting {air}."],
		["king", "Little knight... every coin you take, I will simply eat again."],
		["hero", "He can talk?! Great. Just great."],
		["narrator", "Necromancers fire curses in straight lines. Imps swarm in packs. Shift rolls you out of danger."],
	],
	5: [
		["narrator", "Halfway there. The power-ups of the old knights still glow in the dark."],
		["hero", "Shield, haste, freeze, fury. Thanks, old friends."],
		["narrator", "Orc warriors guard the lower halls. They are slow, but it takes four hits to bring one down."],
	],
	6: [
		["goblin", "Glob is getting hungry! He says you will be dessert!"],
		["hero", "Then he is about to get a very bad stomach ache."],
		["narrator", "Orc shamans heal the monsters around them. Take them out first. Glowing elites carry treasure."],
	],
	7: [
		["hero", "One more floor. I can hear him gurgling down there."],
		["narrator", "Three coins charge a blast. Save it for the king. You will need it."],
	],
	8: [
		["king", "So. The last Tether Knight. You came all this way to be my snack?"],
		["hero", "I came for the gold. And the Keep. Mostly the Keep."],
		["king", "Then come and take it! My children, FEAST!"],
		["narrator", "Glob slams the floor around him. Watch for red tiles, and get ready for his second phase!"],
		["narrator", "Defeat Glob the Slime King to open the final gate!"],
	],
}

const ENDING := [
	["king", "No... my gold... my beautiful gold..."],
	["narrator", "With a final slash, Glob burst into a shower of coins."],
	["narrator", "The gates of {realm} roared back to life, and the Keep was safe once more."],
	["hero", "Not bad for the last knight, huh?"],
	["narrator", "But deeper still, something else is stirring..."],
]


static func lines_for(key) -> Array:
	var src: Array = ENDING if key is String else LINES.get(key, [])
	var fire: bool = GameData.biome == "fire"
	var out: Array = []
	for l in src:
		var text: String = l[1].replace("{realm}", "EMBERHOLD" if fire else "FROSTHOLD")
		out.append([l[0], text.replace("{air}", "hotter" if fire else "colder")])
	return out
```

</details>

<details><summary><code>dialogue.gd</code></summary>

```gdscript
extends CanvasLayer

signal done

const Story := preload("res://story.gd")
const CPS := 45.0

var lines: Array = []
var index := -1
var shown := 0.0
var t := 0.0
var panel: PanelContainer
var portrait: TextureRect
var portrait_box: Control
var name_label: Label
var text_label: Label
var arrow: Label
var skip_label: Label
var last_blip := 0


func start(story_lines: Array) -> void:
	lines = story_lines
	layer = 20
	process_mode = Node.PROCESS_MODE_ALWAYS
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.theme = GameData.make_theme()
	root.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(root)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.45)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(dim)

	panel = PanelContainer.new()
	panel.add_theme_stylebox_override("panel", GameData.stone_box("panel", 14))
	root.add_child(panel)
	panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	panel.offset_left = 24
	panel.offset_right = -24
	panel.offset_bottom = -24
	panel.offset_top = -24
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 18)
	panel.add_child(row)

	portrait_box = Control.new()
	portrait_box.custom_minimum_size = Vector2(110, 110)
	row.add_child(portrait_box)
	portrait = TextureRect.new()
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait.size = Vector2(110, 110)
	portrait.pivot_offset = Vector2(55, 110)
	portrait_box.add_child(portrait)

	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 10)
	row.add_child(col)
	name_label = Label.new()
	name_label.add_theme_font_size_override("font_size", 16)
	name_label.add_theme_color_override("font_color", GameData.pal().accent)
	col.add_child(name_label)
	text_label = Label.new()
	text_label.add_theme_font_size_override("font_size", 16)
	text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	text_label.custom_minimum_size = Vector2(760, 64)
	text_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_child(text_label)
	var foot := HBoxContainer.new()
	col.add_child(foot)
	skip_label = Label.new()
	skip_label.text = "ESC: SKIP"
	skip_label.add_theme_font_size_override("font_size", 16)
	skip_label.modulate.a = 0.45
	foot.add_child(skip_label)
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(gap)
	arrow = Label.new()
	arrow.text = "SPACE / ENTER  >"
	arrow.add_theme_font_size_override("font_size", 16)
	foot.add_child(arrow)

	panel.modulate.a = 0.0
	create_tween().tween_property(panel, "modulate:a", 1.0, 0.25)
	_next()


func _next() -> void:
	index += 1
	if index >= lines.size():
		_finish()
		return
	var speaker: String = lines[index][0]
	name_label.text = Story.SPEAKERS.get(speaker, "")
	name_label.visible = name_label.text != ""
	text_label.text = lines[index][1]
	text_label.visible_characters = 0
	shown = 0.0
	last_blip = 0
	var tex := _portrait(speaker)
	portrait_box.visible = tex != null
	portrait.texture = tex
	portrait.modulate = Color(1.0, 0.85, 0.4) if speaker == "king" else Color.WHITE
	if tex != null:
		portrait.scale = Vector2(0.8, 1.2)
		create_tween().tween_property(portrait, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _portrait(speaker: String) -> Texture2D:
	var p := GameData.pal()
	var path: String = {"hero": p.hero, "goblin": p.goblin, "king": p.slime}.get(speaker, "")
	if path == "":
		return null
	var tex: Texture2D = GameData.art(path)
	var atlas := AtlasTexture.new()
	atlas.atlas = tex
	atlas.region = Rect2(GameData.used_rect(tex))
	return atlas


func _process(delta: float) -> void:
	t += delta
	arrow.modulate.a = 0.4 + 0.6 * float(int(t * 2.5) % 2) if _typed() else 0.0
	if portrait_box.visible:
		portrait.position.y = sin(t * 3.0) * 2.0
	if _typed():
		return
	shown += delta * CPS
	text_label.visible_characters = int(shown)
	if text_label.visible_characters - last_blip >= 3:
		last_blip = text_label.visible_characters
		GameData.sfx("blip", true)


func _typed() -> bool:
	return text_label.visible_characters < 0 or text_label.visible_characters >= text_label.text.length()


func _input(event: InputEvent) -> void:
	if index >= lines.size():
		return
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		_finish()
		return
	var advance: bool = event.is_action_pressed("ui_accept") or event.is_action_pressed("attack") or event.is_action_pressed("tether")
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		advance = true
	if not advance:
		return
	get_viewport().set_input_as_handled()
	if _typed():
		_next()
	else:
		text_label.visible_characters = -1


func _finish() -> void:
	index = lines.size()
	set_process(false)
	var tw := create_tween()
	tw.tween_property(panel, "modulate:a", 0.0, 0.2)
	tw.tween_callback(func():
		done.emit()
		queue_free())
```

</details>

<details><summary><code>board.gd</code></summary>

```gdscript
extends Node2D

var game = null


func _draw() -> void:
	if game == null:
		return
	var p: Dictionary = GameData.pal()
	var t: int = game.TILE
	var cols: int = game.COLS
	var rows: int = game.ROWS
	GameData.draw_bricks(self, Rect2(-720, -480, cols * t + 1440, rows * t + 960))
	draw_rect(Rect2(-6, -6, cols * t + 12, rows * t + 12), p.wall_dark)

	for y in rows:
		for x in cols:
			if game.grid[y][x] == 1:
				continue
			draw_rect(Rect2(x * t, y * t, t, t), p.floor_a if (x + y) % 2 == 0 else p.floor_b)
			if game.grid[y - 1][x] == 1:
				draw_rect(Rect2(x * t, y * t, t, 7), Color(0, 0, 0, 0.28))

	for y in rows:
		for x in cols:
			if game.grid[y][x] != 1:
				continue
			var below_is_wall: bool = y + 1 >= rows or game.grid[y + 1][x] == 1
			var top_h: int = t if below_is_wall else t - 7
			draw_rect(Rect2(x * t, y * t, t, t), p.wall_dark)
			draw_rect(Rect2(x * t, y * t, t, top_h), p.wall)
			draw_rect(Rect2(x * t + 2, y * t + 2, t - 4, top_h - 4), p.wall_top)
```

</details>

<details><summary><code>player.gd</code></summary>

```gdscript
extends Area2D

const GFX := preload("res://gfx.gd")
const MOVES := {
	"move_up": Vector2i.UP, "move_down": Vector2i.DOWN,
	"move_left": Vector2i.LEFT, "move_right": Vector2i.RIGHT,
}
const CHARGE_COINS := 3
const SWING_TIME := 0.32
const HAND := Vector2(4, -8)
const REST_ANGLE := 0.55
const DASH_ANGLE := 1.45
const WINDUP_ANGLE := -1.7
const FOLLOW_ANGLE := 2.6

@export var anchor_scene: PackedScene

var game = null
var cell := Vector2i.ZERO
var prev_cell := Vector2i.ZERO
var facing := Vector2i.RIGHT
var is_moving := false
var dashing := false
var alive := true

var coins := 0
var is_overcharged := false
var invuln := 0.0
var attack_cd := 0.0
var shield := false
var haste := 0.0
var fury := 0.0
var spin_cd := 0.0
var bolt_cd := 0.0
var roll_cd := 0.0
var blade := 19.0

var active_anchor: Node2D = null
var anchor_cell := Vector2i.ZERO
var queued := Vector2i.ZERO
var pending_tether := false
var pending_roll := false

var sprite: Node2D
var body: AnimatedSprite2D
var sword: Sprite2D
var trail: Node2D
var flip := 1.0
var walk_amt := 0.0
var walk_phase := 0.0
var slash_from := 0.0
var trail_alpha := 0.0
var sprite_home := Vector2.ZERO
var sprite_scale := Vector2.ONE
var t := 0.0
var swing_t := 0.0
var step_grace := 0.0
var shield_fx: Node2D


func _ready() -> void:
	add_to_group("player")
	monitoring = false
	monitorable = false
	var cr := get_node_or_null("ColorRect")
	if cr:
		cr.hide()
	var old := get_node_or_null("Sprite2D")
	if old:
		old.queue_free()
	sprite = Node2D.new()
	add_child(sprite)
	var hero: String = GameData.pal().hero_anim
	body = AnimatedSprite2D.new()
	body.sprite_frames = GameData.sprite_frames({"idle": hero + "_idle_anim", "run": hero + "_run_anim"})
	body.centered = false
	var size: Vector2 = body.sprite_frames.get_frame_texture("idle", 0).get_size()
	body.offset = Vector2(-floor(size.x / 2.0), -size.y)
	body.play("idle")
	sprite.add_child(body)
	trail = Node2D.new()
	trail.draw.connect(_draw_trail)
	sprite.add_child(trail)
	sword = Sprite2D.new()
	sword.texture = load("res://anim/%s.png" % GameData.wpn().tex)
	sword.centered = false
	var ws: Vector2 = sword.texture.get_size()
	sword.offset = Vector2(-floor(ws.x / 2.0), -(ws.y - 3.0))
	blade = ws.y - 2.0
	sword.position = HAND
	sword.rotation = REST_ANGLE
	sprite.add_child(sword)
	sprite.scale = Vector2(2, 2)
	sprite.position = Vector2(0, 14)
	sprite_home = sprite.position
	sprite_scale = sprite.scale
	if game == null:
		set_physics_process(false)
		set_process_unhandled_input(false)
		return
	position = game.cell_to_world(cell)
	prev_cell = cell
	shield_fx = GFX.new()
	shield_fx.kind = "shield"
	shield_fx.color = GameData.POWER_COLORS["shield"]
	shield_fx.visible = false
	add_child(shield_fx)


func _draw() -> void:
	draw_set_transform(Vector2(0, 13), 0.0, Vector2(1.0, 0.4))
	draw_circle(Vector2.ZERO, 11.0, Color(0, 0, 0, 0.35))


func _unhandled_input(event: InputEvent) -> void:
	if not alive or not game.playing:
		return
	if event.is_action_pressed("attack"):
		attack()
	elif event.is_action_pressed("skill_spin"):
		spin()
	elif event.is_action_pressed("skill_bolt"):
		bolt()
	elif event.is_action_pressed("dodge"):
		pending_roll = true
	elif event.is_action_pressed("bomb"):
		if GameData.bombs > 0:
			game.place_bomb(cell)
	elif event.is_action_pressed("tether"):
		pending_tether = true
	else:
		for action in MOVES:
			if event.is_action_pressed(action):
				queued = MOVES[action]


func _physics_process(delta: float) -> void:
	invuln = max(0.0, invuln - delta)
	attack_cd = max(0.0, attack_cd - delta)
	haste = max(0.0, haste - delta)
	fury = max(0.0, fury - delta)
	spin_cd = max(0.0, spin_cd - delta)
	bolt_cd = max(0.0, bolt_cd - delta)
	roll_cd = max(0.0, roll_cd - delta)
	t += delta
	var breath: float = 0.0 if is_moving else sin(t * 3.5) * 0.035
	sprite.scale = sprite_scale * Vector2(flip * (1.0 + breath), 1.0 - breath)
	step_grace = max(0.0, step_grace - delta)
	_animate(delta)

	var tint := Color.WHITE
	if is_overcharged:
		tint = Color(1.0, 0.88, 0.35)
	elif fury > 0.0:
		tint = Color(1.0, 0.7, 1.0)
	tint.a = 0.35 if (invuln > 0.0 and fmod(invuln, 0.2) < 0.1) else 1.0
	sprite.modulate = tint
	shield_fx.visible = shield

	if not alive or not game.playing or is_moving:
		return
	if pending_tether:
		pending_tether = false
		tether()
		if is_moving:
			return
	if pending_roll:
		pending_roll = false
		roll()
		if is_moving:
			return
	var d := queued
	queued = Vector2i.ZERO
	if d == Vector2i.ZERO:
		for action in MOVES:
			if Input.is_action_pressed(action):
				d = MOVES[action]
				break
	if d != Vector2i.ZERO:
		try_move(d)


func try_move(d: Vector2i) -> void:
	facing = d
	if d.x != 0:
		flip = -1.0 if d.x < 0 else 1.0
	var target := cell + d
	is_moving = true
	if game.is_wall(target):
		var bump := create_tween()
		bump.tween_property(self, "position", position + Vector2(d) * 4.0, 0.04)
		bump.tween_property(self, "position", game.cell_to_world(cell), 0.05)
		bump.tween_callback(func(): is_moving = false)
		return
	prev_cell = cell
	cell = target
	game.player_cell_changed()
	var dur := 0.075 if haste > 0.0 else 0.115
	if "swift" in GameData.skills:
		dur *= 0.8
	scale = Vector2(0.85, 1.15)
	game.burst(position + Vector2(0, 12), Color(0.85, 0.8, 0.75, 0.7), 4, {"speed": 40.0, "gravity": Vector2(0, -20), "life": 0.35, "size": 2.5, "dir": -Vector2(d), "spread": 60.0})
	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "position", game.cell_to_world(cell), dur)
	tw.tween_property(self, "scale", Vector2.ONE, dur)
	tw.tween_property(sprite, "position:y", sprite_home.y - 3.0, dur * 0.5).set_ease(Tween.EASE_OUT)
	tw.tween_property(sprite, "position:y", sprite_home.y, dur * 0.5).set_ease(Tween.EASE_IN).set_delay(dur * 0.5)
	tw.chain().tween_callback(_move_done)


func _move_done() -> void:
	is_moving = false
	step_grace = 0.1
	game.player_arrived()


func bounce_back() -> void:
	is_moving = true
	cell = prev_cell
	game.player_cell_changed()
	var tw := create_tween()
	tw.tween_property(self, "position", game.cell_to_world(cell), 0.12).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_callback(func(): is_moving = false)


func attack() -> void:
	if attack_cd > 0.0:
		return
	var w := GameData.wpn()
	attack_cd = w.cd
	var all_round := fury > 0.0
	var cells: Array = [cell]
	if all_round:
		for dx in [-1, 0, 1]:
			for dy in [-1, 0, 1]:
				if dx != 0 or dy != 0:
					cells.append(cell + Vector2i(dx, dy))
	else:
		var side := Vector2i(facing.y, facing.x)
		for r in range(1, w.reach + 1):
			if r > 1 and game.is_wall(cell + facing * (r - 1)):
				break
			cells.append(cell + facing * r)
			if w.wide:
				cells.append(cell + facing * r + side)
				cells.append(cell + facing * r - side)
	game.player_attack(cells, max(w.dmg, 2) if all_round else w.dmg, Vector2i.ZERO if all_round else facing, all_round)
	var tw := sprite.create_tween()
	swing_t = SWING_TIME
	tw.tween_property(sprite, "position", sprite_home - Vector2(facing) * 2.0, 0.09).set_ease(Tween.EASE_OUT)
	tw.tween_property(sprite, "position", sprite_home + Vector2(facing) * 5.0, 0.07).set_ease(Tween.EASE_IN)
	tw.tween_property(sprite, "position", sprite_home, 0.16).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func spin() -> void:
	if not "spin" in GameData.skills or spin_cd > 0.0:
		return
	spin_cd = GameData.SKILLS.spin.cd
	attack_cd = 0.25
	swing_t = SWING_TIME
	game.player_spin()
	sprite.rotation = 0.0
	sprite.create_tween().tween_property(sprite, "rotation", TAU * flip, 0.3).set_ease(Tween.EASE_OUT)
	for i in 3:
		get_tree().create_timer(i * 0.06).timeout.connect(_ghost)


func bolt() -> void:
	if not "bolt" in GameData.skills or bolt_cd > 0.0:
		return
	bolt_cd = GameData.SKILLS.bolt.cd
	game.cast_bolt(facing)
	var tw := sprite.create_tween()
	tw.tween_property(sprite, "position", sprite_home - Vector2(facing) * 4.0, 0.06)
	tw.tween_property(sprite, "position", sprite_home, 0.15).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func roll() -> void:
	if roll_cd > 0.0:
		return
	var target := cell
	for i in 2:
		var c := target + facing
		if game.is_wall(c) or game.is_hazard(c) or game.enemy_at(c) != null:
			break
		target = c
	if target == cell:
		return
	roll_cd = 0.6 if "acrobat" in GameData.perks else 1.2
	is_moving = true
	dashing = true
	prev_cell = cell
	cell = target
	game.player_cell_changed()
	GameData.sfx("dodge", true)
	game.burst(position + Vector2(0, 12), Color(0.85, 0.8, 0.75, 0.7), 8, {"speed": 60.0, "gravity": Vector2(0, -20), "life": 0.4, "size": 3.0, "dir": -Vector2(facing), "spread": 50.0})
	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "position", game.cell_to_world(cell), 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	sprite.rotation = 0.0
	tw.tween_property(sprite, "rotation", TAU * (flip if facing.x != 0 else 1.0), 0.2)
	tw.chain().tween_callback(func():
		dashing = false
		is_moving = false
		sprite.rotation = 0.0
		invuln = max(invuln, 0.1)
		game.player_arrived())
	for i in 3:
		get_tree().create_timer(i * 0.05).timeout.connect(_ghost)


func tether() -> void:
	if active_anchor == null:
		anchor_cell = cell
		active_anchor = GFX.new()
		active_anchor.kind = "anchor"
		active_anchor.color = GameData.pal().accent
		active_anchor.position = game.cell_to_world(cell)
		game.objects.add_child(active_anchor)
		GameData.sfx("anchor")
		active_anchor.scale = Vector2(0.2, 0.2)
		active_anchor.create_tween().tween_property(active_anchor, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		return
	if anchor_cell == cell:
		_clear_anchor()
		return
	is_moving = true
	dashing = true
	var from_cell := cell
	game.tether_strike(position, game.cell_to_world(anchor_cell), from_cell, anchor_cell, is_overcharged)
	if is_overcharged:
		is_overcharged = false
		coins = 0
	cell = anchor_cell
	prev_cell = cell
	game.player_cell_changed()
	scale = Vector2(1.4, 0.6)
	var tw := create_tween().set_parallel(true).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(self, "position", game.cell_to_world(cell), 0.15)
	tw.tween_property(self, "scale", Vector2.ONE, 0.15)
	tw.chain().tween_callback(_dash_done)
	for i in 4:
		get_tree().create_timer(i * 0.035).timeout.connect(_ghost)


func _ghost() -> void:
	var g: Node2D = sprite.duplicate()
	g.scale = sprite.scale * scale
	g.modulate = Color(GameData.pal().accent, 0.55)
	game.fx_layer.add_child(g)
	g.global_position = sprite.global_position
	var tw := g.create_tween()
	tw.tween_property(g, "modulate:a", 0.0, 0.25)
	tw.tween_callback(g.queue_free)


func _dash_done() -> void:
	dashing = false
	is_moving = false
	_clear_anchor()
	game.player_arrived()


func _clear_anchor() -> void:
	if is_instance_valid(active_anchor):
		active_anchor.queue_free()
	active_anchor = null


func add_charge() -> bool:
	if is_overcharged:
		return false
	coins += 1
	if coins >= CHARGE_COINS:
		is_overcharged = true
		return true
	return false


func take_damage(amount: int) -> bool:
	if not alive or invuln > 0.0 or dashing:
		return false
	if shield:
		shield = false
		invuln = 0.8
		game.on_shield_break()
		return true
	if GameData.hp - amount <= 0 and "laststand" in GameData.perks and not game.laststand_used:
		game.laststand_used = true
		GameData.hp = 1
		invuln = 1.5
		game.on_player_hurt()
		game.float_text(position, "LAST STAND!", Color(1, 0.85, 0.3))
		return true
	GameData.hp -= amount
	invuln = 1.2
	game.on_player_hurt()
	if GameData.hp <= 0:
		GameData.hp = 0
		alive = false
		game.game_over()
	return true


func die_anim() -> void:
	set_physics_process(false)
	sprite.modulate = Color(1, 0.45, 0.45)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "position:y", position.y - 20.0, 0.3).set_ease(Tween.EASE_OUT)
	tw.tween_property(sprite, "rotation", TAU * 2.0, 1.0).set_ease(Tween.EASE_IN)
	tw.tween_property(self, "scale", Vector2(0.1, 0.1), 1.0).set_ease(Tween.EASE_IN)
	tw.tween_property(self, "modulate:a", 0.0, 1.0)


func enter_portal(at: Vector2) -> void:
	set_physics_process(false)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "position", at, 0.5).set_trans(Tween.TRANS_QUAD)
	tw.tween_property(sprite, "rotation", TAU * 3.0, 0.7).set_ease(Tween.EASE_IN)
	tw.tween_property(self, "scale", Vector2.ZERO, 0.7).set_ease(Tween.EASE_IN)


func _animate(delta: float) -> void:
	var walking: bool = (is_moving or step_grace > 0.0) and not dashing
	walk_amt = move_toward(walk_amt, 1.0 if walking else 0.0, delta * 7.0)
	walk_phase += delta * 15.0 * walk_amt
	body.play("run" if walking else "idle")
	body.speed_scale = 1.4 if haste > 0.0 else 1.0
	sword.position = HAND + Vector2(0, -absf(sin(walk_phase)) * walk_amt + sin(t * 3.5) * 0.4 * (1.0 - walk_amt))
	var target := REST_ANGLE + sin(t * 2.0) * 0.05 + sin(walk_phase) * 0.15 * walk_amt
	if dashing:
		target = DASH_ANGLE
	if swing_t > 0.0:
		swing_t = max(0.0, swing_t - delta)
		var k := 1.0 - swing_t / SWING_TIME
		if k < 0.28:
			sword.rotation = lerpf(REST_ANGLE, WINDUP_ANGLE, ease(k / 0.28, 0.4))
			slash_from = sword.rotation
		elif k < 0.5:
			sword.rotation = lerpf(WINDUP_ANGLE, FOLLOW_ANGLE, ease((k - 0.28) / 0.22, 2.2))
			trail_alpha = 1.0
		else:
			sword.rotation = lerpf(FOLLOW_ANGLE, target, ease((k - 0.5) / 0.5, 0.35))
	else:
		sword.rotation = lerpf(sword.rotation, target, 1.0 - exp(-delta * 18.0))
	trail_alpha = max(0.0, trail_alpha - delta * 6.0)
	trail.queue_redraw()


func _draw_trail() -> void:
	if trail_alpha <= 0.0:
		return
	var a0 := sword.rotation - PI / 2.0
	var a1 := slash_from - PI / 2.0
	var pts := PackedVector2Array()
	var cols := PackedColorArray()
	var steps := 16
	var c := Color(1.0, 0.95, 0.82)
	for i in steps + 1:
		var a := lerpf(a0, a1, float(i) / steps)
		pts.append(sword.position + Vector2.from_angle(a) * blade)
		cols.append(Color(c, trail_alpha * (1.0 - float(i) / steps)))
	for i in range(steps, -1, -1):
		var a := lerpf(a0, a1, float(i) / steps)
		pts.append(sword.position + Vector2.from_angle(a) * blade * 0.35)
		cols.append(Color(c, 0.0))
	trail.draw_polygon(pts, cols)
```

</details>

<details><summary><code>enemy.gd</code></summary>

```gdscript
extends Area2D

const DIRS: Array[Vector2i] = [Vector2i.RIGHT, Vector2i.LEFT, Vector2i.DOWN, Vector2i.UP]
const CHARGE_RANGE := 5

var game = null
var cell := Vector2i.ZERO
var kind := "slime"
var tough := false
var hp := 1
var max_hp := 1
var summon_cd := 5.0
var t := randf() * TAU
var sprite_scale := Vector2.ONE
var stun := 0.0
var spawn_t := 0.0
var flash := 0.0
var step_cd := 0.0
var windup := 0.0
var charge_cd := 1.5
var charge_dir := Vector2i.ZERO
var dead := false
var sprite: AnimatedSprite2D
var sprite_home := Vector2.ZERO
var move_tw: Tween
var run_t := 0.0
var elite := false
var burn_t := 0.0
var chill_t := 0.0
var poison_t := 0.0
var dot_cd := 1.0
var shoot_cd := 2.0
var heal_cd := 3.0
var phase := 1
var slam_cd := 5.0
var rain_cd := 3.0


func setup(g, at: Vector2i, enemy_kind: String, delay: float, is_elite: bool = false) -> void:
	game = g
	elite = is_elite
	cell = at
	kind = enemy_kind
	tough = kind == "big"
	spawn_t = delay


func _ready() -> void:
	add_to_group("enemy")
	monitoring = false
	monitorable = false
	var cr := get_node_or_null("ColorRect")
	if cr:
		cr.hide()
	var timer := get_node_or_null("Timer")
	if timer:
		timer.stop()
	var old_sprite := get_node_or_null("Sprite2D")
	if old_sprite:
		old_sprite.hide()
	var p := GameData.pal()
	var size := 2.0
	var anims := {"idle": p.slime_anim + "_anim"}
	match kind:
		"goblin":
			hp = 2
			size = 3.0
			anims = {"idle": "goblin_idle_anim", "run": "goblin_run_anim"}
		"skeleton":
			hp = 2
			size = 2.5
			anims = {"idle": "skelet_idle_anim", "run": "skelet_run_anim"}
		"orc":
			hp = 4
			size = 2.5
			anims = {"idle": "orc_warrior_idle_anim", "run": "orc_warrior_run_anim"}
		"big":
			hp = 2
			size = 2.5
		"imp":
			size = 2.0
			anims = {"idle": "imp_idle_anim", "run": "imp_run_anim"}
		"necro":
			hp = 2
			size = 2.5
			anims = {"idle": "necromancer_anim"}
		"shaman":
			hp = 3
			size = 2.5
			anims = {"idle": "orc_shaman_idle_anim", "run": "orc_shaman_run_anim"}
		"king":
			hp = 14
			size = 4.0
			var crown = load("res://gfx.gd").new()
			crown.kind = "crown"
			crown.color = Color(1.0, 0.8, 0.2)
			crown.position = Vector2(0, -54)
			add_child(crown)
	sprite = AnimatedSprite2D.new()
	sprite.sprite_frames = GameData.sprite_frames(anims)
	sprite.centered = false
	var fs: Vector2 = sprite.sprite_frames.get_frame_texture("idle", 0).get_size()
	sprite.offset = Vector2(-floor(fs.x / 2.0), -fs.y)
	sprite.position = Vector2(0, 13)
	sprite.scale = Vector2(size, size)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if kind == "big":
		sprite.modulate = Color(0.85, 0.65, 1.0)
	elif kind == "king":
		sprite.modulate = Color(1.0, 0.85, 0.4)
	add_child(sprite)
	sprite.play("idle")
	sprite.frame = randi() % sprite.sprite_frames.get_frame_count("idle")
	if elite:
		hp = hp * 2 + 1
		sprite.scale *= 1.3
	if GameData.level > 8:
		hp += (GameData.level - 6) / 3 * (3 if kind == "king" else 1)
	sprite_home = sprite.position
	sprite_scale = sprite.scale
	max_hp = hp
	if game == null:
		set_physics_process(false)
		return
	position = game.cell_to_world(cell)
	step_cd = randf_range(0.2, 0.6)
	if spawn_t > 0.0:
		scale = Vector2(0.2, 0.2)
		create_tween().tween_property(self, "scale", Vector2.ONE, spawn_t)


func _draw() -> void:
	draw_set_transform(Vector2(0, 12), 0.0, Vector2(1.0, 0.4))
	draw_circle(Vector2.ZERO, {"slime": 9.0, "king": 22.0}.get(kind, 12.0), Color(0, 0, 0, 0.35))
	if elite:
		var pulse: float = 0.5 + 0.5 * sin(t * 1.5)
		draw_arc(Vector2.ZERO, 16.0 + pulse * 3.0, 0.0, TAU, 32, Color(1, 0.8, 0.2, 0.5 + 0.4 * pulse), 3.0, true)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _physics_process(delta: float) -> void:
	if dead:
		return
	flash = max(0.0, flash - delta)
	var frozen: bool = game.freeze_time > 0.0
	if flash > 0.0:
		modulate = Color(3, 3, 3)
	elif spawn_t > 0.0:
		modulate = Color(1, 1, 1, 0.5)
	elif frozen:
		modulate = Color(0.55, 0.85, 1.4)
	elif windup > 0.0:
		modulate = Color(1.9, 0.6, 0.6)
	elif burn_t > 0.0:
		modulate = Color(1.6, 0.8, 0.5)
	elif chill_t > 0.0:
		modulate = Color(0.6, 0.9, 1.6)
	elif poison_t > 0.0:
		modulate = Color(0.6, 1.4, 0.5)
	elif elite:
		modulate = Color(1.2, 1.1, 0.8)
	else:
		modulate = Color.WHITE
	if elite:
		queue_redraw()

	if not frozen:
		t += delta * (3.0 if kind == "king" else 6.0)
		var amp: float = 0.03 if kind in ["goblin", "skeleton", "orc"] else 0.07
		sprite.scale = sprite_scale * Vector2(1.0 + sin(t) * amp, 1.0 - sin(t) * amp)
	if not game.playing:
		return
	if burn_t > 0.0 or poison_t > 0.0:
		dot_cd -= delta
		if dot_cd <= 0.0:
			dot_cd = 1.0
			_dot(Color(1, 0.55, 0.2) if burn_t > 0.0 else Color(0.5, 1, 0.4))
			if dead:
				return
	burn_t = max(0.0, burn_t - delta)
	poison_t = max(0.0, poison_t - delta)
	chill_t = max(0.0, chill_t - delta)
	if spawn_t > 0.0:
		spawn_t -= delta
		return
	if frozen:
		return
	if stun > 0.0:
		stun -= delta
		return

	if kind == "king":
		if phase == 1 and hp <= max_hp / 2:
			phase = 2
			sprite_scale *= 1.1
			sprite.modulate = Color(1.0, 0.55, 0.35)
			game.boss_enraged()
		slam_cd -= delta
		if slam_cd <= 0.0:
			slam_cd = 6.0 if phase == 1 else 4.0
			_slam()
			return
		if phase == 2:
			rain_cd -= delta
			if rain_cd <= 0.0:
				rain_cd = 3.5
				game.slime_rain()
		summon_cd -= delta
		if summon_cd <= 0.0:
			summon_cd = 9.0 if phase == 1 else 6.0
			scale = Vector2(1.3, 0.7)
			create_tween().tween_property(self, "scale", Vector2.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			game.king_summon(cell)

	if sprite.sprite_frames.has_animation("run"):
		run_t = max(0.0, run_t - delta)
		var moving: bool = windup > 0.0 or run_t > 0.0
		sprite.play("run" if moving else "idle")
	if kind == "goblin":
		sprite.flip_h = game.player.position.x < position.x
		charge_cd = max(0.0, charge_cd - delta)
		if windup > 0.0:
			windup -= delta
			sprite.position.x = sprite_home.x + randf_range(-1.5, 1.5)
			if windup <= 0.0:
				sprite.position = sprite_home
				_charge()
			return
		if charge_cd <= 0.0 and _can_charge():
			windup = 0.45
			charge_cd = 3.0
			return
	elif kind in ["skeleton", "orc", "imp", "necro", "shaman"]:
		sprite.flip_h = game.player.position.x < position.x
		if kind == "necro":
			shoot_cd -= delta
			if windup > 0.0:
				windup -= delta
				if windup <= 0.0:
					game.enemy_shot(position + Vector2(0, -10), Vector2(charge_dir))
					shoot_cd = 2.5
				return
			if shoot_cd <= 0.0 and _lined_up(7, false):
				windup = 0.5
				return
		elif kind == "shaman":
			heal_cd -= delta
			if heal_cd <= 0.0:
				heal_cd = 4.0
				game.shaman_heal(self)
	else:
		sprite.flip_h = game.player.position.x > position.x

	step_cd -= delta
	if step_cd <= 0.0:
		var near: bool = int(game.dist.get(cell, 99)) <= 4
		var wait := 0.36 if near else 0.55
		if kind == "king":
			wait *= 1.8 if phase == 1 else 1.1
		elif kind == "imp":
			wait *= 0.6
		elif kind in ["necro", "shaman"]:
			wait *= 1.4
		elif kind == "skeleton":
			wait *= 0.8
		elif kind == "orc":
			wait *= 1.5
		elif kind != "slime":
			wait *= 1.25
		if chill_t > 0.0:
			wait *= 1.8
		step_cd = wait * game.enemy_speed
		_step()


func _step() -> void:
	var best := Vector2i.ZERO
	var best_d: int = game.dist.get(cell, 9999)
	var options: Array = []
	for d in DIRS:
		var c: Vector2i = cell + d
		if not game.enemy_can_enter(c, self):
			continue
		options.append(d)
		var v: int = game.dist.get(c, 9999)
		if v < best_d or (v == best_d and best != Vector2i.ZERO and randf() < 0.5):
			best_d = v
			best = d
	if options.is_empty():
		return
	if best == Vector2i.ZERO:
		if randf() < 0.5:
			return
		best = options[randi() % options.size()]
	elif randf() < 0.12:
		best = options[randi() % options.size()]
	scale = Vector2(1.25, 0.75)
	_go(cell + best, 0.14)
	var hop := create_tween()
	hop.tween_property(sprite, "position:y", sprite_home.y - 5.0, 0.07).set_ease(Tween.EASE_OUT)
	hop.tween_property(sprite, "position:y", sprite_home.y, 0.07).set_ease(Tween.EASE_IN)


func _can_charge() -> bool:
	return _lined_up(CHARGE_RANGE, true)


func _lined_up(reach: int, walk: bool) -> bool:
	var dv: Vector2i = game.player.cell - cell
	if dv == Vector2i.ZERO or (dv.x != 0 and dv.y != 0):
		return false
	var n: int = abs(dv.x) + abs(dv.y)
	if n < 2 or n > reach:
		return false
	charge_dir = Vector2i(signi(dv.x), signi(dv.y))
	for i in range(1, n):
		var c: Vector2i = cell + charge_dir * i
		if game.is_wall(c) or (walk and not game.enemy_can_enter(c, self)):
			return false
	return true


func _slam() -> void:
	var cells: Array = []
	var r := 1 if phase == 1 else 2
	for dx in range(-r, r + 1):
		for dy in range(-r, r + 1):
			if abs(dx) + abs(dy) <= r + 1:
				cells.append(cell + Vector2i(dx, dy))
	game.telegraph(cells, 0.9, 1)
	stun = 1.2
	var tw := create_tween()
	tw.tween_property(sprite, "position:y", sprite_home.y - 26.0, 0.45).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tw.tween_property(sprite, "position:y", sprite_home.y, 0.45).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)


func apply_status(s: String) -> void:
	if dead:
		return
	match s:
		"burn":
			if burn_t <= 0.0:
				GameData.sfx("burn", true)
				dot_cd = 1.0
			burn_t = 3.0
		"poison":
			if poison_t <= 0.0:
				GameData.sfx("poison", true)
				dot_cd = 1.0
			poison_t = 4.0
		"chill":
			if chill_t <= 0.0:
				GameData.sfx("chill", true)
			chill_t = 3.0


func _dot(col: Color) -> void:
	flash = 0.06
	game.burst(position + Vector2(0, -10), col, 6, {"speed": 60.0, "gravity": Vector2(0, -60), "size": 2.5, "life": 0.5})
	hp -= 1
	if hp <= 0:
		die(false)


func _charge() -> void:
	var target := cell
	var steps := 0
	while steps < CHARGE_RANGE:
		var c := target + charge_dir
		if not game.enemy_can_enter(c, self):
			break
		target = c
		steps += 1
		if c == game.player.cell:
			break
	if steps == 0:
		return
	stun = 0.05 * steps + 0.4
	scale = Vector2(1.3, 0.8)
	_go(target, 0.05 * steps)


func _go(target: Vector2i, dur: float) -> void:
	cell = target
	run_t = 0.4
	if move_tw:
		move_tw.kill()
	move_tw = create_tween().set_parallel(true)
	move_tw.tween_property(self, "position", game.cell_to_world(cell), dur).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	move_tw.tween_property(self, "scale", Vector2.ONE, dur)
	move_tw.chain().tween_callback(_arrived)


func _arrived() -> void:
	if not dead and game.is_hazard(cell):
		die(true)


func _cancel_windup() -> void:
	windup = 0.0
	sprite.position = sprite_home


func hit(dmg: int, knock: Vector2i) -> void:
	if dead:
		return
	flash = 0.1
	_cancel_windup()
	GameData.sfx("enemy_hit", true)
	game._fx("spark", position + Vector2(randf_range(-6, 6), -10), Color(1, 0.95, 0.75), {"r1": 14.0, "r0": randf() * TAU, "life": 0.18})
	game.burst(position + Vector2(0, -6), Color.WHITE, 6, {"speed": 120.0, "size": 2.0, "life": 0.3})
	if kind == "king":
		knock = Vector2i.ZERO
	if knock != Vector2i.ZERO and game.is_hazard(cell + knock):
		stun = 1.0
		_go(cell + knock, 0.1)
		return
	hp -= dmg
	if hp <= 0:
		die(false)
		return
	stun = 0.15 if kind == "king" else 0.5
	if knock != Vector2i.ZERO and game.enemy_can_enter(cell + knock, self):
		_go(cell + knock, 0.1)


func shove_from(from: Vector2i) -> void:
	stun = 0.7
	_cancel_windup()
	var order: Array = []
	var dv := cell - from
	if dv != Vector2i.ZERO:
		order.append(Vector2i(signi(dv.x), 0) if abs(dv.x) >= abs(dv.y) else Vector2i(0, signi(dv.y)))
	var rest := DIRS.duplicate()
	rest.shuffle()
	order.append_array(rest)
	for d in order:
		var c: Vector2i = cell + d
		if c != from and game.enemy_can_enter(c, self):
			_go(c, 0.12)
			return


func relocate(to: Vector2i) -> void:
	stun = 1.5
	_cancel_windup()
	_go(to, 0.15)


func die(by_hazard: bool) -> void:
	if dead:
		return
	dead = true
	game.enemies.erase(self)
	game.enemy_killed(self, by_hazard)
	if move_tw:
		move_tw.kill()
	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "scale", Vector2(0.1, 0.1), 0.18)
	tw.tween_property(self, "modulate:a", 0.0, 0.18)
	tw.chain().tween_callback(queue_free)
```

</details>

<details><summary><code>coin.gd</code></summary>

```gdscript
extends Area2D

var cell := Vector2i.ZERO
var t := randf() * TAU
var sprite: AnimatedSprite2D


func _ready() -> void:
	monitoring = false
	monitorable = false
	modulate = Color.WHITE
	var cr := get_node_or_null("ColorRect")
	if cr:
		cr.hide()
	sprite = AnimatedSprite2D.new()
	sprite.sprite_frames = GameData.sprite_frames({"spin": "coin_anim"})
	sprite.scale = Vector2(2.5, 2.5)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)
	sprite.play("spin")
	sprite.frame = randi() % 4


func _process(delta: float) -> void:
	t += delta
	sprite.position.y = -1.0 + sin(t * 4.0) * 2.0


func collect() -> void:
	set_process(false)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "position:y", position.y - 18.0, 0.25)
	tw.tween_property(self, "scale", Vector2(1.6, 1.6), 0.25)
	tw.tween_property(self, "modulate:a", 0.0, 0.25)
	tw.chain().tween_callback(queue_free)
```

</details>

<details><summary><code>hazard.gd</code></summary>

```gdscript
extends Area2D

var cell := Vector2i.ZERO
var t := randf() * TAU
var flame: Sprite2D
var base_scale := Vector2.ONE


func _ready() -> void:
	monitoring = false
	monitorable = false
	var cr := get_node_or_null("ColorRect")
	if cr:
		cr.hide()
	flame = get_node_or_null("Sprite2D")
	if flame == null:
		flame = Sprite2D.new()
		add_child(flame)
	var p := GameData.pal()
	GameData.fit_sprite(flame, GameData.art("res://Untitled_2-removebg-preview.png"), 26.0, 12.0)
	flame.material = GameData.tint_material(p.hazard)
	base_scale = flame.scale
	var fire: bool = GameData.biome == "fire"
	add_child(GameData.particles(p.hazard.lightened(0.3), 3, false, {"life": 1.4, "speed": 22.0, "spread": 30.0, "gravity": Vector2(0, -18 if fire else 14), "box": Vector2(11, 8), "size": 2.0}))


func _process(delta: float) -> void:
	t += delta * 6.0
	flame.scale = base_scale * Vector2(1.0 + 0.06 * sin(t), 1.0 + 0.1 * sin(t * 1.3))
	queue_redraw()


func _draw() -> void:
	var p := GameData.pal()
	var glow: float = 0.5 + 0.5 * sin(t * 0.7)
	draw_rect(Rect2(-15, -15, 30, 30), p.pit)
	draw_rect(Rect2(-11, -11, 22, 22), Color(p.hazard, 0.18 + 0.14 * glow))
	draw_rect(Rect2(-15, -15, 30, 30), Color(p.hazard, 0.55 + 0.3 * glow), false, 2.0)


func _on_area_entered(_area: Area2D) -> void:
	pass
```

</details>

<details><summary><code>gfx.gd</code></summary>

```gdscript
extends Node2D

const ONE_SHOT := ["ring", "burst", "slash", "splat", "explosion", "spark", "shock", "flash", "warn"]

var kind := "ring"
var color := Color.WHITE
var life := 0.4
var r0 := 4.0
var r1 := 40.0
var ptype := "heart"
var open := false
var dir := Vector2.RIGHT
var full := false
var t := 0.0
var slots := 0
var lit := 0
var open_t := 0.0
var lit_t := {}


func _process(delta: float) -> void:
	t += delta
	if open:
		open_t = min(1.0, open_t + delta * 1.4)
	if kind in ONE_SHOT and t >= life:
		queue_free()
		return
	queue_redraw()


func _draw() -> void:
	var k: float = clamp(t / max(life, 0.01), 0.0, 1.0)
	match kind:
		"ring":
			var r: float = lerp(r0, r1, 1.0 - pow(1.0 - k, 2.0))
			draw_circle(Vector2.ZERO, r, Color(color, 0.22 * (1.0 - k)))
			draw_arc(Vector2.ZERO, r, 0.0, TAU, 48, Color(color, 1.0 - k), lerp(5.0, 1.0, k), true)
		"burst":
			for i in 8:
				var v := Vector2.from_angle(i * TAU / 8.0 + 0.3)
				draw_line(v * lerp(4.0, r1 * 0.6, k), v * lerp(8.0, r1, k), Color(color, 1.0 - k), 2.0)
		"slash":
			var c := Color(color, 1.0 - k * 0.8)
			var w: float = 6.0 * (1.0 - k) + 1.5
			if full:
				draw_arc(Vector2.ZERO, 34.0, 0.0, TAU * min(1.0, k * 1.8), 40, c, w, true)
			else:
				var a := dir.angle()
				draw_arc(Vector2.ZERO, 30.0, a - 1.15, a - 1.15 + 2.3 * min(1.0, k * 1.8), 18, c, w, true)
		"anchor":
			var pulse: float = 0.5 + 0.5 * sin(t * 6.0)
			draw_arc(Vector2.ZERO, 10.0 + pulse * 3.0, 0.0, TAU, 32, Color(color, 0.7 - pulse * 0.4), 2.0, true)
			draw_colored_polygon(PackedVector2Array([Vector2(0, -7), Vector2(7, 0), Vector2(0, 7), Vector2(-7, 0)]), color)
			draw_colored_polygon(PackedVector2Array([Vector2(0, -3), Vector2(3, 0), Vector2(0, 3), Vector2(-3, 0)]), Color.WHITE)
		"portal":
			_portal()
		"explosion":
			for i in 7:
				var a := r0 + i * TAU / 7.0
				var v := Vector2.from_angle(a) * r1 * ease(k, 0.4) * (0.7 + 0.3 * (i % 2))
				var pr: float = r1 * 0.45 * (1.0 - k)
				draw_circle(v + Vector2(0, -k * 10.0), pr * 1.3, Color(0.25, 0.22, 0.22, 0.5 * (1.0 - k)))
				draw_circle(v, pr, color.lerp(Color(1, 0.95, 0.6), 1.0 - k))
			draw_circle(Vector2.ZERO, r1 * 0.55 * (1.0 - k * k), Color(1, 1, 0.85, 1.0 - k))
			draw_arc(Vector2.ZERO, r1 * (0.6 + k), 0.0, TAU, 40, Color(color, 1.0 - k), 3.0 * (1.0 - k) + 1.0, true)
		"spark":
			var sz: float = r1 * sin(k * PI)
			draw_set_transform(Vector2.ZERO, r0 + k * 1.5, Vector2.ONE)
			draw_colored_polygon(PackedVector2Array([Vector2(0, -sz), Vector2(sz * 0.22, -sz * 0.22), Vector2(sz, 0), Vector2(sz * 0.22, sz * 0.22), Vector2(0, sz), Vector2(-sz * 0.22, sz * 0.22), Vector2(-sz, 0), Vector2(-sz * 0.22, -sz * 0.22)]), Color(color, 1.0 - k * 0.5))
			draw_circle(Vector2.ZERO, sz * 0.25, Color.WHITE)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		"shock":
			draw_set_transform(Vector2(0, 10), 0.0, Vector2(1.0, 0.45))
			for i in 2:
				var kk: float = clamp(k * 1.3 - i * 0.3, 0.0, 1.0)
				draw_arc(Vector2.ZERO, r1 * ease(kk, 0.4), 0.0, TAU, 40, Color(color, 1.0 - kk), 6.0 * (1.0 - kk) + 1.0, true)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		"flash":
			draw_circle(Vector2.ZERO, r1, Color(color, 0.8 * (1.0 - k)))
		"bomb":
			var blink: bool = fmod(t, max(0.06, 0.3 - t * 0.15)) < 0.05
			draw_circle(Vector2(0, 10), 9.0, Color(0, 0, 0, 0.3))
			draw_circle(Vector2(0, 2), 9.0, Color(1, 0.3, 0.3) if blink else Color(0.12, 0.12, 0.16))
			draw_circle(Vector2(-3, -1), 2.5, Color(1, 1, 1, 0.5))
			draw_line(Vector2(3, -6), Vector2(6, -11), Color(0.7, 0.6, 0.4), 2.0)
			draw_circle(Vector2(6, -12), 2.0 + randf() * 1.5, Color(1, 0.85, 0.3))
		"warn":
			var pulse: float = 0.5 + 0.5 * sin(t * 18.0)
			draw_rect(Rect2(-15, -15, 30, 30), Color(color, 0.15 + 0.15 * pulse))
			draw_circle(Vector2.ZERO, 13.0 * k, Color(color, 0.45))
			draw_rect(Rect2(-15, -15, 30, 30), Color(color, 0.8), false, 2.0)
		"orb":
			draw_circle(Vector2.ZERO, 8.0 + sin(t * 25.0), Color(color, 0.35))
			draw_circle(Vector2.ZERO, 5.0, color)
			draw_circle(Vector2.ZERO, 2.5, Color(1, 1, 1, 0.9))
		"bolt":
			var back := -dir.normalized()
			for i in 6:
				draw_circle(back * i * 4.0, 6.0 - i, Color(color, 0.8 - i * 0.12))
			draw_circle(Vector2.ZERO, 7.0 + sin(t * 30.0), Color(color, 0.5))
			draw_circle(Vector2.ZERO, 4.0, Color(1, 1, 0.9))
		"powerup":
			var o := Vector2(0.0, sin(t * 3.0) * 2.0)
			draw_circle(o, 12.0, color.darkened(0.7))
			draw_arc(o, 12.0, 0.0, TAU, 32, color, 2.0, true)
			draw_set_transform(o, 0.0, Vector2.ONE)
			_glyph()
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		"splat":
			var a: float = 0.6 * (1.0 - k * k)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.55))
			draw_circle(Vector2.ZERO, r1, Color(color.darkened(0.25), a))
			for i in 6:
				var v := Vector2.from_angle(r0 + i * 1.1) * r1 * (1.1 + 0.25 * (i % 3))
				draw_circle(v, r1 * (0.22 + 0.08 * (i % 2)), Color(color.darkened(0.25), a))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		"crown":
			var bob: float = sin(t * 3.0) * 1.5
			var pts := PackedVector2Array([Vector2(-12, 6), Vector2(-12, -6), Vector2(-6, 0), Vector2(0, -10), Vector2(6, 0), Vector2(12, -6), Vector2(12, 6)])
			for i in pts.size():
				pts[i].y += bob
			draw_colored_polygon(pts, color)
			pts.append(pts[0])
			draw_polyline(pts, color.darkened(0.5), 1.5)
			for x in [-6, 0, 6]:
				draw_circle(Vector2(x, 2 + bob), 2.0, Color("ff4d63"))
		"shield":
			var c2 := Vector2(0, -6)
			draw_circle(c2, 21.0, Color(color, 0.12))
			draw_arc(c2, 21.0, 0.0, TAU, 40, Color(color, 0.6 + 0.3 * sin(t * 5.0)), 2.5, true)


func _glyph() -> void:
	match ptype:
		"heart":
			draw_colored_polygon(GameData.heart_points(14.0), color)
		"shield":
			draw_colored_polygon(PackedVector2Array([Vector2(-6, -7), Vector2(6, -7), Vector2(6, 1), Vector2(0, 8), Vector2(-6, 1)]), color)
		"haste":
			draw_colored_polygon(PackedVector2Array([Vector2(1, -9), Vector2(-6, 1), Vector2(-1, 1), Vector2(-3, 9), Vector2(6, -2), Vector2(1, -2)]), color)
		"freeze":
			for i in 3:
				var v := Vector2.from_angle(i * PI / 3.0) * 8.0
				draw_line(-v, v, color, 2.0)
		"fury":
			var pts := PackedVector2Array()
			for i in 8:
				pts.append(Vector2.from_angle(i * TAU / 8.0 - PI / 2.0) * (9.0 if i % 2 == 0 else 3.5))
			draw_colored_polygon(pts, color)


func _portal() -> void:
	var stone := Color(0.55, 0.55, 0.62)
	var glow: float = ease(open_t, 0.4)
	if open_t > 0.0:
		var beam_h: float = 70.0 * glow * (1.0 - 0.35 * open_t) + 6.0 * sin(t * 5.0)
		draw_rect(Rect2(-10, -beam_h, 20, beam_h), Color(color, 0.12 * glow))
		draw_rect(Rect2(-4, -beam_h, 8, beam_h), Color(color, 0.18 * glow))
		draw_circle(Vector2.ZERO, (17.0 + 2.0 * sin(t * 4.0)) * glow, Color(color, 0.3))
		draw_circle(Vector2.ZERO, 13.0 * glow, Color(0.02, 0.01, 0.06, 0.95))
		for arm in 4:
			var pts := PackedVector2Array()
			for j in 12:
				var f := j / 11.0
				var a: float = t * 4.0 + arm * TAU / 4.0 + f * 3.2
				pts.append(Vector2.from_angle(a) * (2.0 + f * 11.0) * glow)
			draw_polyline(pts, Color.WHITE.lerp(color, 0.4 + 0.15 * arm), 1.6, true)
		for i in 6:
			var a2: float = -t * 2.0 + i * TAU / 6.0
			var rr: float = 15.0 + 2.0 * sin(t * 6.0 + i)
			draw_circle(Vector2.from_angle(a2) * rr * glow, 1.6, Color(1, 1, 1, 0.9))
		if open_t < 1.0:
			draw_arc(Vector2.ZERO, 14.0 + 50.0 * open_t, 0.0, TAU, 40, Color(color, 1.0 - open_t), 4.0, true)
	else:
		draw_circle(Vector2.ZERO, 12.0, Color(0.05, 0.05, 0.08, 0.85))
		draw_arc(Vector2.ZERO, 12.0, 0.0, TAU, 32, Color(stone, 0.9), 2.0, true)
		draw_circle(Vector2.ZERO, 4.0 + 2.0 * float(lit) / max(slots, 1), Color(color, 0.25 + 0.5 * float(lit) / max(slots, 1)))
	for i in slots:
		var a3: float = -PI / 2.0 + i * TAU / max(slots, 1) + (t * 0.8 if open_t > 0.0 else 0.0)
		var p := Vector2.from_angle(a3) * 16.0
		var on: bool = i < lit or open_t > 0.0
		if on:
			var since: float = t - float(lit_t.get(i, -9.0))
			var pop: float = 1.0 + 1.5 * max(0.0, 1.0 - since * 4.0)
			draw_circle(p, 3.2 * pop, Color(color, 0.35))
			draw_circle(p, 1.8 * pop, Color(1, 1, 0.9))
		else:
			draw_circle(p, 1.8, Color(stone, 0.6))


func light_rune() -> void:
	if lit < slots:
		lit_t[lit] = t
		lit += 1
```

</details>

<details><summary><code>hud.gd</code></summary>

```gdscript
extends CanvasLayer

var game = null
var root: Control
var hearts: Control
var pips: Control
var level_label: Label
var obj_label: Label
var score_label: Label
var gold_label: Label
var skill_label: Label
var chips := {}
var banner: PanelContainer
var banner_title: Label
var banner_sub: Label
var banner_tw: Tween
var overlay: Control
var overlay_title: Label
var overlay_body: Label
var overlay_buttons: VBoxContainer
var _sig := ""
var boss_bar: Control
var hint: Label
var _last_hp := -1
var _last_coins := 0


func _ready() -> void:
	layer = 10
	process_mode = Node.PROCESS_MODE_ALWAYS
	root = Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = GameData.make_theme()
	root.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(root)
	_build_bar()
	_build_hint()
	_build_boss_bar()
	_build_banner()
	_build_overlay()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and game != null:
		game.toggle_pause()
		get_viewport().set_input_as_handled()


func _label(text: String, size: int, color = null) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	if color != null:
		l.add_theme_color_override("font_color", color)
	return l


func _spacer() -> Control:
	var s := Control.new()
	s.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	s.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return s


func _build_bar() -> void:
	var p := GameData.pal()
	var bar := PanelContainer.new()
	bar.add_theme_stylebox_override("panel", GameData.stone_box("panel", 2))
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(bar)
	bar.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE, Control.PRESET_MODE_MINSIZE, 6)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	bar.add_child(row)

	hearts = Control.new()
	hearts.custom_minimum_size = Vector2(26 * GameData.max_hp, 28)
	hearts.draw.connect(_draw_hearts)
	row.add_child(hearts)

	level_label = _label("", 16)
	row.add_child(level_label)
	row.add_child(_spacer())

	obj_label = _label("", 16, p.accent)
	row.add_child(obj_label)
	row.add_child(_spacer())

	row.add_child(_label("CHARGE", 16, Color(p.text, 0.7)))
	pips = Control.new()
	pips.custom_minimum_size = Vector2(3 * 18, 28)
	pips.draw.connect(_draw_pips)
	row.add_child(pips)

	score_label = _label("", 16)
	row.add_child(score_label)
	gold_label = _label("", 16, Color(1, 0.8, 0.25))
	row.add_child(gold_label)

	var chip_row := HBoxContainer.new()
	chip_row.alignment = BoxContainer.ALIGNMENT_END
	chip_row.add_theme_constant_override("separation", 18)
	chip_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(chip_row)
	chip_row.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	chip_row.offset_top = 68
	chip_row.offset_bottom = 68
	chip_row.offset_right = -26
	for type in ["shield", "haste", "fury", "freeze"]:
		var chip := _label("", 16, GameData.POWER_COLORS[type])
		chip.visible = false
		chip_row.add_child(chip)
		chips[type] = chip


func _build_hint() -> void:
	hint = _label("MOVE: WASD   SLASH: J   TETHER: SPACE   ROLL: SHIFT   BOMB: B   PAUSE: ESC", 16, Color(GameData.pal().text, 0.6))
	skill_label = _label("", 16)
	root.add_child(skill_label)
	skill_label.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT, Control.PRESET_MODE_MINSIZE, 8)
	skill_label.offset_top = -64
	skill_label.offset_bottom = -40
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	root.add_child(hint)
	hint.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE, Control.PRESET_MODE_MINSIZE, 8)


func _build_boss_bar() -> void:
	boss_bar = Control.new()
	boss_bar.custom_minimum_size = Vector2(420, 40)
	boss_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	boss_bar.visible = false
	boss_bar.draw.connect(_draw_boss_bar)
	root.add_child(boss_bar)
	boss_bar.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM, Control.PRESET_MODE_MINSIZE, 8)
	boss_bar.offset_left = -210
	boss_bar.offset_right = 210
	boss_bar.offset_top = -52
	boss_bar.offset_bottom = -8


func _draw_boss_bar() -> void:
	var b = game.boss
	if b == null:
		return
	var w := boss_bar.size.x
	var gold := Color(1, 0.82, 0.3)
	boss_bar.draw_string(GameData.pixel_font(), Vector2(0, 14), "GLOB THE SLIME KING" + ("  -  ENRAGED" if b.phase == 2 else ""), HORIZONTAL_ALIGNMENT_CENTER, w, 16, gold)
	boss_bar.draw_rect(Rect2(0, 22, w, 16), Color(0, 0, 0, 0.7))
	boss_bar.draw_rect(Rect2(2, 24, (w - 4) * float(b.hp) / b.max_hp, 12), Color("e0404f"))
	boss_bar.draw_rect(Rect2(2, 24, (w - 4) * float(b.hp) / b.max_hp, 4), Color("ff8a94"))
	boss_bar.draw_rect(Rect2(0, 22, w, 16), gold, false, 2.0)


func _build_banner() -> void:
	var holder := HBoxContainer.new()
	holder.alignment = BoxContainer.ALIGNMENT_CENTER
	holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(holder)
	holder.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	holder.offset_top = 84
	holder.offset_bottom = 84
	banner = PanelContainer.new()
	banner.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	banner.visible = false
	holder.add_child(banner)
	var col := VBoxContainer.new()
	banner.add_child(col)
	col.add_theme_constant_override("separation", 10)
	banner_title = _label("", 24, GameData.pal().accent)
	banner_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(banner_title)
	banner_sub = _label("", 16)
	banner_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(banner_sub)


func _build_overlay() -> void:
	overlay = Control.new()
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.visible = false
	root.add_child(overlay)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.62)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(400, 0)
	panel.add_theme_stylebox_override("panel", GameData.stone_box("panel", 16))
	center.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 16)
	panel.add_child(col)
	overlay_title = _label("", 32, GameData.pal().accent)
	overlay_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(overlay_title)
	overlay_body = _label("", 16)
	overlay_body.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(overlay_body)
	overlay_buttons = VBoxContainer.new()
	overlay_buttons.add_theme_constant_override("separation", 10)
	col.add_child(overlay_buttons)


func _draw_hearts() -> void:
	for i in GameData.max_hp:
		var pts := GameData.heart_points(22.0, Vector2(13 + i * 26, 14))
		var full: bool = i < GameData.hp
		hearts.draw_colored_polygon(pts, Color("ff4d63") if full else Color(0, 0, 0, 0.45))
		pts.append(pts[0])
		hearts.draw_polyline(pts, Color("ffd0d6") if full else Color(1, 1, 1, 0.25), 1.5, true)


func _draw_pips() -> void:
	var gold := Color(1, 0.85, 0.3)
	var filled: int = 3 if game.player.is_overcharged else min(game.player.coins, 3)
	for i in 3:
		var c := Vector2(9 + i * 18, 14)
		if i < filled:
			pips.draw_circle(c, 6.5, gold)
		else:
			pips.draw_circle(c, 6.5, Color(0, 0, 0, 0.45))
		pips.draw_arc(c, 6.5, 0.0, TAU, 20, Color(gold, 0.9 if i < filled else 0.35), 1.5, true)


func refresh() -> void:
	var pl = game.player
	var sig := "%d/%d/%d/%s" % [GameData.hp, GameData.max_hp, pl.coins, pl.is_overcharged]
	if sig != _sig:
		_sig = sig
		hearts.custom_minimum_size.x = 26 * GameData.max_hp
		hearts.queue_redraw()
		pips.queue_redraw()
		if _last_hp >= 0 and GameData.hp < _last_hp:
			hearts.pivot_offset = hearts.size * 0.5
			var tw := create_tween()
			for i in 4:
				tw.tween_property(hearts, "position:x", hearts.position.x + (5.0 if i % 2 == 0 else -5.0), 0.04)
			tw.tween_property(hearts, "position:x", hearts.position.x, 0.04)
		_last_hp = GameData.hp
	if game.coins_got != _last_coins:
		_last_coins = game.coins_got
		obj_label.pivot_offset = obj_label.size * 0.5
		obj_label.scale = Vector2(1.35, 1.35)
		create_tween().tween_property(obj_label, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	boss_bar.visible = game.boss != null
	hint.visible = not boss_bar.visible
	if boss_bar.visible:
		boss_bar.queue_redraw()
	level_label.text = "LEVEL %d  ·  %s" % [GameData.level, game.map_name]
	score_label.text = "SCORE  %05d" % GameData.total_score
	gold_label.text = "GOLD  %d" % GameData.gold
	var parts: Array = ["[SHIFT] ROLL %s" % ("READY" if pl.roll_cd <= 0.0 else "%.1f" % pl.roll_cd), "[B] BOMBS %d" % GameData.bombs]
	for id in ["spin", "bolt"]:
		if id in GameData.skills:
			var s: Dictionary = GameData.SKILLS[id]
			var cd: float = pl.spin_cd if id == "spin" else pl.bolt_cd
			parts.append("[%s] %s %s" % [s.key, s.name, "READY" if cd <= 0.0 else "%.1f" % cd])
	skill_label.text = "   ".join(parts)
	skill_label.visible = true
	if game.boss != null:
		obj_label.text = "DEFEAT THE KING"
	elif game.portal.open:
		obj_label.text = "PORTAL OPEN"
	else:
		obj_label.text = "COINS  %d / %d" % [game.coins_got, game.coins_total]
	_chip("shield", pl.shield, "SHIELD")
	_chip("haste", pl.haste > 0.0, "HASTE %d" % ceil(pl.haste))
	_chip("fury", pl.fury > 0.0, "FURY %d" % ceil(pl.fury))
	_chip("freeze", game.freeze_time > 0.0, "FREEZE %d" % ceil(game.freeze_time))


func _chip(type: String, on: bool, text: String) -> void:
	chips[type].visible = on
	chips[type].text = text


func show_banner(title: String, sub: String, secs: float) -> void:
	banner_title.text = title
	banner_sub.text = sub
	banner_sub.visible = sub != ""
	banner.visible = true
	banner.modulate.a = 0.0
	banner.pivot_offset = banner.size * 0.5
	banner.scale = Vector2(0.7, 0.7)
	create_tween().tween_property(banner, "scale", Vector2.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	if banner_tw:
		banner_tw.kill()
	banner_tw = create_tween()
	banner_tw.tween_property(banner, "modulate:a", 1.0, 0.2)
	banner_tw.tween_interval(secs)
	banner_tw.tween_property(banner, "modulate:a", 0.0, 0.4)
	banner_tw.tween_callback(banner.hide)


func show_overlay(title: String, body: String, buttons: Array) -> void:
	overlay_title.text = title
	overlay_body.text = body
	overlay_body.visible = body != ""
	for b in overlay_buttons.get_children():
		b.queue_free()
	var first: Button = null
	for entry in buttons:
		var b := Button.new()
		b.text = entry[0]
		b.custom_minimum_size = Vector2(0, 46)
		b.pressed.connect(entry[1])
		overlay_buttons.add_child(b)
		if first == null:
			first = b
	overlay.visible = true
	overlay.modulate.a = 0.0
	create_tween().tween_property(overlay, "modulate:a", 1.0, 0.2)
	overlay_title.pivot_offset = overlay_title.size * 0.5
	overlay_title.scale = Vector2(0.4, 0.4)
	create_tween().tween_property(overlay_title, "scale", Vector2.ONE, 0.45).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	await get_tree().create_timer(0.5).timeout
	if is_instance_valid(first) and overlay.visible:
		first.grab_focus()


func hide_overlay() -> void:
	overlay.visible = false
```

</details>

<details><summary><code>menu.gd</code></summary>

```gdscript
extends Control

var bg: ColorRect
var title: Label
var cards := {}
var wall: Control
var torches: Array = []
var time := 0.0
var embers: CPUParticles2D
var upg_panel: Control
var upg_list: VBoxContainer
var souls_label: Label


func _ready() -> void:
	get_tree().paused = false
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	bg = ColorRect.new()
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	wall = Control.new()
	wall.set_anchors_preset(Control.PRESET_FULL_RECT)
	wall.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wall.draw.connect(func(): GameData.draw_bricks(wall, Rect2(Vector2.ZERO, wall.size)))
	add_child(wall)
	embers = CPUParticles2D.new()
	add_child(embers)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 16)
	center.add_child(col)

	title = _label("TETHER SWAP", 64)
	title.add_theme_constant_override("shadow_offset_x", 6)
	title.add_theme_constant_override("shadow_offset_y", 6)
	var title_row := HBoxContainer.new()
	title_row.alignment = BoxContainer.ALIGNMENT_CENTER
	title_row.add_theme_constant_override("separation", 36)
	col.add_child(title_row)
	title_row.add_child(_torch())
	title_row.add_child(title)
	title_row.add_child(_torch())

	col.add_child(_label("Glob the Slime King stole the gold. Only one knight is left.", 16))
	var info := "Souls: %d" % GameData.souls
	if GameData.best_score > 0:
		info = "Best run: %d points - level %d   ·   %s" % [GameData.best_score, GameData.best_level, info]
	if GameData.daily_best > 0:
		info += "   ·   Daily best: %d" % GameData.daily_best
	col.add_child(_label(info, 16, 0.7))

	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 20)
	col.add_child(row)
	var group := ButtonGroup.new()
	row.add_child(_card("fire", "FIRE", "Lava pits", group))
	row.add_child(_card("ice", "ICE", "Frost pits", group))

	var play := Button.new()
	play.text = "PLAY"
	play.custom_minimum_size = Vector2(320, 60)
	play.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	play.add_theme_font_size_override("font_size", 24)
	play.pressed.connect(_on_play_pressed)
	var play_row := HBoxContainer.new()
	play_row.alignment = BoxContainer.ALIGNMENT_CENTER
	play_row.add_theme_constant_override("separation", 16)
	col.add_child(play_row)
	var daily := Button.new()
	daily.text = "DAILY RUN"
	daily.custom_minimum_size = Vector2(200, 60)
	daily.pressed.connect(func():
		GameData.start_daily()
		GameData.go("res://main.tscn"))
	play_row.add_child(daily)
	play_row.add_child(play)
	var upg := Button.new()
	upg.text = "UPGRADES"
	upg.custom_minimum_size = Vector2(200, 60)
	upg.pressed.connect(_open_upgrades)
	play_row.add_child(upg)

	var help := PanelContainer.new()
	col.add_child(help)
	help.add_child(_label(
		"MOVE: WASD   SLASH: J   TETHER: SPACE   ROLL: SHIFT   BOMB: B\n"
		+ "Grab every coin to open the portal, then step in.\n"
		+ "Space drops an anchor. Press again to zip back.\n"
		+ "Pick perks, shop between floors, spend souls on upgrades!", 16))

	select_biome(GameData.biome)
	play.grab_focus()
	GameData.music("menu")
	_build_upgrades()
	var ver := _label("VERSION 6  ·  ROGUELIKE UPDATE", 16, 0.5)
	add_child(ver)
	ver.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 12)
	col.modulate.a = 0.0
	create_tween().tween_property(col, "modulate:a", 1.0, 0.6)


func _process(delta: float) -> void:
	time += delta
	title.pivot_offset = title.size * 0.5
	title.rotation = sin(time * 1.3) * 0.02
	title.scale = Vector2.ONE * (1.0 + sin(time * 2.0) * 0.025)
	embers.position = Vector2(size.x * 0.5, size.y + 8.0)
	embers.emission_rect_extents = Vector2(size.x * 0.5, 4.0)
	for t in torches:
		t.queue_redraw()


func _torch() -> Control:
	var t := Control.new()
	t.custom_minimum_size = Vector2(36, 84)
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var seed_offset := torches.size() * 2.3
	t.draw.connect(func(): _draw_torch(t, seed_offset))
	torches.append(t)
	return t


func _draw_torch(t: Control, offset: float) -> void:
	var p := GameData.pal()
	var flame: Color = p.hazard
	var u := 4.0
	var mid := 18.0
	var step: float = floor(time * 9.0) + offset
	t.draw_circle(Vector2(mid, 30), 30.0 + sin(step) * 2.0, Color(flame, 0.07))
	t.draw_rect(Rect2(mid - u, 48, u * 2, 32), Color("5a3a22"))
	t.draw_rect(Rect2(mid - u, 48, u, 32), Color("7a5232"))
	t.draw_rect(Rect2(mid - u * 3, 40, u * 6, u * 2), Color("3a3a40"))
	t.draw_rect(Rect2(mid - u * 3, 40, u * 6, u), Color("5c5c66"))
	var heights := [2, 4, 6, 4, 2]
	for i in 5:
		var h: int = heights[i] + int(round(sin(step * 1.7 + i * 2.1)))
		var x := mid - u * 2.5 + i * u
		t.draw_rect(Rect2(x, 40 - h * u, u, h * u), flame)
		if i >= 1 and i <= 3 and h > 2:
			t.draw_rect(Rect2(x, 40 - (h - 2) * u, u, (h - 2) * u), flame.lightened(0.55))


func _label(text: String, size: int, alpha: float = 1.0) -> Label:
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", size)
	l.modulate.a = alpha
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _card(biome: String, heading: String, blurb: String, group: ButtonGroup) -> Button:
	var p: Dictionary = GameData.PALETTES[biome]
	var b := Button.new()
	b.toggle_mode = true
	b.button_group = group
	b.custom_minimum_size = Vector2(230, 180)
	b.pressed.connect(func(): select_biome(biome))
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 8)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(box)

	var tex: Texture2D = GameData.art(p.hero)
	var atlas := AtlasTexture.new()
	atlas.atlas = tex
	atlas.region = Rect2(GameData.used_rect(tex))
	var pic := TextureRect.new()
	pic.texture = atlas
	pic.custom_minimum_size = Vector2(0, 92)
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(pic)
	var head := _label(heading, 24)
	head.add_theme_color_override("font_color", p.accent)
	box.add_child(head)
	box.add_child(_label(blurb, 16, 0.8))
	cards[biome] = b
	return b


func select_biome(b: String) -> void:
	GameData.biome = b
	var p := GameData.pal()
	theme = GameData.make_theme()
	bg.color = p.bg
	wall.queue_redraw()
	var fresh := GameData.particles(p.hazard, 40, false, {"life": 6.0, "speed": 60.0, "spread": 20.0, "gravity": Vector2(0, -6), "box": Vector2(400, 4), "size": 3.0})
	embers.replace_by(fresh)
	embers.queue_free()
	embers = fresh
	title.add_theme_color_override("font_color", p.accent)
	for key in cards:
		cards[key].set_pressed_no_signal(key == b)


func _build_upgrades() -> void:
	upg_panel = Control.new()
	upg_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	upg_panel.visible = false
	add_child(upg_panel)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.7)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	upg_panel.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	upg_panel.add_child(center)
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", GameData.stone_box("panel", 18))
	center.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 14)
	panel.add_child(col)
	var head := _label("PERMANENT UPGRADES", 32)
	head.add_theme_color_override("font_color", GameData.pal().accent)
	col.add_child(head)
	col.add_child(_label("Earn souls when a run ends. Upgrades last forever.", 16, 0.7))
	souls_label = _label("", 24)
	souls_label.add_theme_color_override("font_color", Color(0.7, 0.85, 1))
	col.add_child(souls_label)
	upg_list = VBoxContainer.new()
	upg_list.add_theme_constant_override("separation", 10)
	col.add_child(upg_list)
	var close := Button.new()
	close.text = "BACK"
	close.custom_minimum_size = Vector2(200, 46)
	close.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	close.pressed.connect(func(): upg_panel.visible = false)
	col.add_child(close)


func _open_upgrades() -> void:
	upg_panel.visible = true
	upg_panel.modulate.a = 0.0
	create_tween().tween_property(upg_panel, "modulate:a", 1.0, 0.2)
	_fill_upgrades()


func _fill_upgrades() -> void:
	souls_label.text = "SOULS  %d" % GameData.souls
	for c in upg_list.get_children():
		c.queue_free()
	for id in GameData.UPGRADES:
		var u: Dictionary = GameData.UPGRADES[id]
		var lvl := GameData.upg(id)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 16)
		upg_list.add_child(row)
		var text := _label("%s  %d/%d\n%s" % [u.name, lvl, u.max, u.desc], 16)
		text.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		text.custom_minimum_size = Vector2(380, 0)
		row.add_child(text)
		var b := Button.new()
		b.custom_minimum_size = Vector2(170, 46)
		if lvl >= u.max:
			b.text = "MAXED"
			b.disabled = true
		else:
			b.text = "%d SOULS" % GameData.upgrade_cost(id)
			b.pressed.connect(_buy_upgrade.bind(id))
		row.add_child(b)


func _buy_upgrade(id: String) -> void:
	var cost := GameData.upgrade_cost(id)
	if GameData.souls < cost:
		GameData.sfx("error")
		return
	GameData.souls -= cost
	GameData.upgrades[id] = GameData.upg(id) + 1
	GameData.save()
	GameData.sfx("upgrade")
	var p := GameData.particles(Color(0.7, 0.85, 1), 30, true, {"speed": 240.0, "gravity": Vector2(0, 300), "size": 4.0})
	p.position = souls_label.global_position + souls_label.size / 2.0
	add_child(p)
	_fill_upgrades()


func _on_play_pressed() -> void:
	GameData.new_run()
	GameData.go("res://main.tscn")
```

</details>

<details><summary><code>shop.gd</code></summary>

```gdscript
extends Control

const GREETINGS := [
	"Welcome, knight! Gold for steel, steel for slime.",
	"Ah, a customer! Everything is for sale. Even the dust.",
	"Glob's gold spends just as well down here. Heh heh.",
	"Deeper floors bite harder. Better buy something sharp.",
]

var tab := "weapons"
var grid: GridContainer
var gold_label: Label
var hp_label: Label
var speech: Label
var wizard: AnimatedSprite2D
var wizard_box: Control
var tabs := {}
var fx: Node2D
var t := 0.0


func _ready() -> void:
	get_tree().paused = false
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	var p := GameData.pal()
	theme = GameData.make_theme()
	var bg := ColorRect.new()
	bg.color = p.bg
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var wall := Control.new()
	wall.set_anchors_preset(Control.PRESET_FULL_RECT)
	wall.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wall.draw.connect(func(): GameData.draw_bricks(wall, Rect2(Vector2.ZERO, wall.size)))
	add_child(wall)
	var motes := GameData.particles(p.accent, 30, false, {"life": 5.0, "speed": 30.0, "spread": 40.0, "gravity": Vector2(0, -8), "box": Vector2(600, 4), "size": 2.0})
	motes.position = Vector2(576, 660)
	add_child(motes)

	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 24)
	add_child(margin)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 14)
	margin.add_child(col)

	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 24)
	col.add_child(top)
	var title := _label("THE WANDERING WIZARD", 32, p.accent)
	top.add_child(title)
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(gap)
	hp_label = _label("", 16, Color("ff5a6e"))
	top.add_child(hp_label)
	gold_label = _label("", 24, Color(1, 0.8, 0.25))
	top.add_child(gold_label)

	var body := HBoxContainer.new()
	body.add_theme_constant_override("separation", 24)
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	col.add_child(body)

	var left := VBoxContainer.new()
	left.custom_minimum_size = Vector2(250, 0)
	left.add_theme_constant_override("separation", 12)
	body.add_child(left)
	var bubble := PanelContainer.new()
	bubble.add_theme_stylebox_override("panel", GameData.stone_box("panel", 12))
	left.add_child(bubble)
	speech = _label("", 16)
	speech.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	speech.custom_minimum_size = Vector2(220, 90)
	bubble.add_child(speech)
	wizard_box = Control.new()
	wizard_box.custom_minimum_size = Vector2(250, 220)
	left.add_child(wizard_box)
	wizard = AnimatedSprite2D.new()
	wizard.sprite_frames = GameData.sprite_frames({"idle": "wizzard_m_idle_anim"})
	wizard.scale = Vector2(6, 6)
	wizard.position = Vector2(125, 110)
	wizard.play("idle")
	wizard_box.add_child(wizard)

	var right := VBoxContainer.new()
	right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right.add_theme_constant_override("separation", 12)
	body.add_child(right)
	var tab_row := HBoxContainer.new()
	tab_row.add_theme_constant_override("separation", 10)
	right.add_child(tab_row)
	var group := ButtonGroup.new()
	for key in ["weapons", "skills", "potions"]:
		var b := Button.new()
		b.text = key.to_upper()
		b.toggle_mode = true
		b.button_group = group
		b.custom_minimum_size = Vector2(150, 40)
		b.pressed.connect(_show_tab.bind(key))
		tab_row.add_child(b)
		tabs[key] = b
	grid = GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 12)
	right.add_child(grid)

	var go := Button.new()
	go.text = "ENTER LEVEL %d" % GameData.level
	go.custom_minimum_size = Vector2(320, 54)
	go.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	go.add_theme_font_size_override("font_size", 24)
	go.pressed.connect(_leave)
	col.add_child(go)

	fx = Node2D.new()
	add_child(fx)
	GameData.music("menu")
	_say(GREETINGS[randi() % GREETINGS.size()])
	tabs["weapons"].button_pressed = true
	_show_tab("weapons")
	go.grab_focus()


func _process(delta: float) -> void:
	t += delta
	wizard.position.y = 110.0 + sin(t * 2.0) * 4.0


func _label(text: String, size: int, color = null) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	if color != null:
		l.add_theme_color_override("font_color", color)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _say(text: String) -> void:
	speech.text = text
	speech.visible_ratio = 0.0
	create_tween().tween_property(speech, "visible_ratio", 1.0, text.length() / 45.0)
	wizard.scale = Vector2(6.6, 5.4)
	create_tween().tween_property(wizard, "scale", Vector2(6, 6), 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _refresh_top() -> void:
	gold_label.text = "GOLD  %d" % GameData.gold
	hp_label.text = "HP  %d / %d" % [GameData.hp, GameData.max_hp]


func _show_tab(key: String) -> void:
	tab = key
	_refresh_top()
	for c in grid.get_children():
		c.queue_free()
	match key:
		"weapons":
			for id in GameData.WEAPONS:
				var w: Dictionary = GameData.WEAPONS[id]
				var state := "%d G" % w.price
				if GameData.weapon == id:
					state = "EQUIPPED"
				elif id in GameData.owned:
					state = "EQUIP"
				var stats := "DMG %d  %s" % [w.dmg, "FAST" if w.cd < 0.25 else ("SLOW" if w.cd > 0.4 else "")]
				grid.add_child(_card(_tex(w.tex), w.name, w.desc + "\n" + stats, state, GameData.weapon == id, _buy_weapon.bind(id)))
		"skills":
			for id in GameData.SKILLS:
				var s: Dictionary = GameData.SKILLS[id]
				var owned: bool = id in GameData.skills
				grid.add_child(_card(null, s.name, s.desc, "LEARNED" if owned else "%d G" % s.price, owned, _buy_skill.bind(id), s.color))
		"potions":
			for id in GameData.ITEMS:
				var it: Dictionary = GameData.ITEMS[id]
				var done: bool = (id == "ward" and GameData.ward) or (id == "lucky" and GameData.lucky) or (id == "elixir" and GameData.max_hp >= GameData.HP_CAP)
				var price := "%d G" % it.price
				if id == "bomb":
					price += "  (HAVE %d)" % GameData.bombs
				grid.add_child(_card(_tex(it.tex) if it.tex != "" else null, it.name, it.desc, "READY" if done else price, done, _buy_item.bind(id), Color(1, 0.5, 0.25)))


func _tex(file: String) -> Texture2D:
	return load("res://anim/%s.png" % file)


func _card(tex: Texture2D, title_text: String, desc: String, state: String, done: bool, action: Callable, icon_color = null) -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(250, 150)
	b.pressed.connect(func(): action.call(b))
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 4)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(box)
	var icon := Control.new()
	icon.custom_minimum_size = Vector2(0, 52)
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icon.draw.connect(func():
		var c := Vector2(icon.size.x / 2.0, 26)
		if tex != null:
			var s: Vector2 = tex.get_size()
			var k: float = floor(min(48.0 / s.y, 60.0 / s.x))
			icon.draw_set_transform(c, 0.6 if s.y > s.x * 2.0 else 0.0, Vector2(k, k))
			icon.draw_texture(tex, -s / 2.0)
			icon.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		else:
			icon.draw_circle(c, 22.0, Color(icon_color, 0.25))
			icon.draw_arc(c, 22.0, 0.0, TAU, 32, icon_color, 2.5, true)
			icon.draw_string(GameData.pixel_font(), c + Vector2(-30, 8), title_text.substr(0, 1), HORIZONTAL_ALIGNMENT_CENTER, 60, 24, icon_color))
	box.add_child(icon)
	var n := _label(title_text, 16, GameData.pal().accent)
	n.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(n)
	var d := _label(desc, 16, Color(1, 1, 1, 0.75))
	d.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	d.add_theme_font_size_override("font_size", 8)
	box.add_child(d)
	var st := _label(state, 16, Color(0.6, 1, 0.6) if done else Color(1, 0.8, 0.25))
	st.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(st)
	return b


func _pay(price: int, b: Button) -> bool:
	if GameData.gold < price:
		GameData.sfx("error")
		_say("Not enough gold, friend. Come back richer!")
		var x := b.position.x
		var tw := b.create_tween()
		for i in 4:
			tw.tween_property(b, "position:x", x + (6.0 if i % 2 == 0 else -6.0), 0.04)
		tw.tween_property(b, "position:x", x, 0.04)
		return false
	GameData.gold -= price
	GameData.sfx("buy")
	_celebrate(b)
	return true


func _celebrate(b: Button) -> void:
	var center := b.global_position + b.size / 2.0
	var p := GameData.particles(Color(1, 0.85, 0.3), 30, true, {"speed": 260.0, "gravity": Vector2(0, 400), "size": 4.0, "life": 0.8})
	p.position = center
	fx.add_child(p)
	var ring := GameData.particles(GameData.pal().accent, 20, true, {"speed": 180.0, "gravity": Vector2.ZERO, "drag": 200.0, "size": 3.0})
	ring.position = center
	fx.add_child(ring)
	gold_label.pivot_offset = gold_label.size / 2.0
	gold_label.scale = Vector2(1.4, 1.4)
	create_tween().tween_property(gold_label, "scale", Vector2.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _buy_weapon(id: String, b: Button) -> void:
	var w: Dictionary = GameData.WEAPONS[id]
	if GameData.weapon == id:
		_say("You're already holding it. Nice grip.")
		return
	if not id in GameData.owned:
		if not _pay(w.price, b):
			return
		GameData.owned.append(id)
		_say("The %s! A fine choice. Try not to drop it in lava." % w.name.to_lower())
	else:
		_say("Swapping blades? Wise.")
	GameData.weapon = id
	GameData.sfx("equip")
	_show_tab(tab)


func _buy_skill(id: String, b: Button) -> void:
	var s: Dictionary = GameData.SKILLS[id]
	if id in GameData.skills:
		_say("You already know %s." % s.name.to_lower())
		return
	if not _pay(s.price, b):
		return
	GameData.skills.append(id)
	GameData.sfx("unlock")
	_say("%s learned! %s." % [s.name, s.desc])
	_show_tab(tab)


func _buy_item(id: String, b: Button) -> void:
	var it: Dictionary = GameData.ITEMS[id]
	match id:
		"potion":
			if GameData.hp >= GameData.max_hp:
				_say("You're already at full health.")
				return
		"elixir":
			if GameData.max_hp >= GameData.HP_CAP:
				_say("Your heart can't get any bigger!")
				return
		"ward":
			if GameData.ward:
				_say("The ward is already on you.")
				return
		"lucky":
			if GameData.lucky:
				_say("Luck doesn't stack. Sadly.")
				return
	if not _pay(it.price, b):
		return
	GameData.sfx("potion")
	match id:
		"potion":
			GameData.hp += 1
		"elixir":
			GameData.max_hp += 1
			GameData.hp += 1
		"ward":
			GameData.ward = true
		"lucky":
			GameData.lucky = true
		"bomb":
			GameData.bombs += 1
	_say("Bottoms up! %s." % it.desc)
	_show_tab(tab)


func _leave() -> void:
	GameData.sfx("warp")
	GameData.go("res://main.tscn")
```

</details>
