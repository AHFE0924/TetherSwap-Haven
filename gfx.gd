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
