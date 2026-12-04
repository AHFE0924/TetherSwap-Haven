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
	if hazards.has(c) or coins.has(c) or powerups.has(c) or c == portal_cell:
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
		if randf() < orc_chance:
			kind = "orc"
		elif randf() < skeleton_chance:
			kind = "skeleton"
		elif randf() < goblin_chance:
			kind = "goblin"
		elif randf() < tough_chance:
			kind = "big"
		else:
			kind = "slime"
	var e = EnemyScene.instantiate()
	e.setup(self, c, kind, delay)
	actors.add_child(e)
	enemies.append(e)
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
	n = int(round(n * gold_mult))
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
	for e in enemies.duplicate():
		if e.dead:
			continue
		for c in cells:
			if e.cell == c or e.position.distance_to(cell_to_world(c)) < 14.0:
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
	var p := GameData.pal()
	var goo: Color = p.goblin_goo if e.kind == "goblin" else p.goo
	if e.kind == "king":
		goo = Color(1, 0.85, 0.3)
	GameData.sfx({"goblin": "goblin", "king": "explosion", "skeleton": "bones", "orc": "orc"}.get(e.kind, "slime"), true)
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
	add_gold({"slime": 1, "big": 2, "goblin": 2, "skeleton": 2, "orc": 4, "king": 30}.get(e.kind, 1), e.position)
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
			hud.show_overlay("THE END", "%s is saved!\n\nScore  %d\n\nThanks for playing!" % [realm, GameData.total_score],
				[["Endless Mode", _next_level], ["Main Menu", _to_menu]]))
		return
	await get_tree().create_timer(0.6).timeout
	hud.show_overlay("LEVEL %d CLEAR!" % lvl, body, [["Visit the Shop", _next_level], ["Main Menu", _to_menu]])


func game_over() -> void:
	playing = false
	GameData.music("")
	GameData.sfx("game_over")
	GameData.record()
	player.die_anim()
	burst(player.position, Color(1, 0.3, 0.3), 30, {"speed": 200.0, "size": 4.0})
	await get_tree().create_timer(1.1).timeout
	var body := "You reached level %d\n\nScore  %d\nBest  %d" % [GameData.level, GameData.total_score, GameData.best_score]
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
