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
