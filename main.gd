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
