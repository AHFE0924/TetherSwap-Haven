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
