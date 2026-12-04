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
