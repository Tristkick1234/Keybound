extends Area2D

var animation = "MovingWallsAnimations/move_anim_0"

var has_set_animation = true

var start_pos: Vector2
@export var active: bool = true
@export var end_pos: Vector2 = Vector2(740, 324)
@export var time: float
@export var reversed: bool = false
var has_set_reversed = false

var dest

var tweening = true

# Called when the node enters the scene tree for the first time.
func _ready():
	if not has_set_animation:
		animation = set_animation(get_meta("anim_id"))
		has_set_animation = true
		$move_anim.play(animation)
	
	start_pos = global_position
	dest = start_pos

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if has_node("rotate"):
		$rotate.play("rotate")
	
	if active:
		if tweening:
			if reversed:
				if not has_set_reversed:
					dest = end_pos
					has_set_reversed = true
					
			var twn = create_tween()
			twn.tween_property(self, "global_position", dest, time).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
			twn.finished.connect(Callable(self, "tween_finished"))
			tweening = false
		
func tween_finished():
	dest = start_pos if dest == end_pos else end_pos
	tweening = true
	
func set_animation(val):
	return "MovingWallsAnimations/move_anim_{n}".format({'n': val})

func set_animation_locations(pos1, pos2):
	$move_anim.get_animation(animation).track_set_key_value(0, 0, pos1)
	$move_anim.get_animation(animation).track_set_key_value(0, 1, pos2)
	$move_anim.get_animation(animation).track_set_key_value(0, 2, pos1)

func set_speed(val):
	$move_anim.speed_scale = val
	return $move_anim.speed_scale
