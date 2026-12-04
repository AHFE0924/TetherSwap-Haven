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
