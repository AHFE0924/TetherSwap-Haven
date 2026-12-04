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
