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
