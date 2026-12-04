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
