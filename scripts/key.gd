extends Area2D

var LOCKED_TEXTURE = preload("res://img/A-key-locked.png")
var UNLOCKED_TEXTURE = preload("res://img/A-key.png")

var locked = true

var collected = false

var played_key_sfx: bool = false

var texture = LOCKED_TEXTURE if locked else UNLOCKED_TEXTURE

# Called when the node enters the scene tree for the first time.
func _ready():
	$KeyGlow/alpha_animation.play("alpha")
	$bounce_animation.play("bounce_animation")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if locked:
		texture = LOCKED_TEXTURE
	else:
		texture = UNLOCKED_TEXTURE
	$Sprite2D.texture = texture
	
	if collected:
		z_index = 2
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		if not played_key_sfx:
			$collect_sfx.play()
			played_key_sfx = true
#		var center_tween = create_tween().set_parallel(true)
#		center_tween.tween_property($Sprite2D, "global_position", get_viewport_rect().size / 2, 3)
#		center_tween.tween_property($KeyGlow, "global_position", get_viewport_rect().size / 2 - Vector2(5, 5), 3)
#		center_tween.tween_property($Sprite2D, "scale", Vector2(3, 3), 1)
#		center_tween.tween_property($Sprite2D, "rotation", 10, 3).set_ease(Tween.EASE_OUT)
#		$KeyGlow.scale += Vector2(0.05, 0.05)

func reset_animations(npos):
	$bounce_animation.get_animation("bounce_animation").track_set_key_value(0, 0, npos)
	$bounce_animation.get_animation("bounce_animation").track_set_key_value(0, 1, npos + Vector2(0, 20))
	$bounce_animation.get_animation("bounce_animation").track_set_key_value(0, 2, npos)
