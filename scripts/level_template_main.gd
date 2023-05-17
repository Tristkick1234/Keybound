extends Node2D

const PLAYER_SCENE = preload("res://scenes/player.scn")
const KEY_SCENE = preload("res://scenes/key.scn")
const BUTTON_SCENE = preload("res://scenes/button.scn")

# Called when the node enters the scene tree for the first time.
func _ready():
	$background_rotate_animation.play("spinning_background")
	
	var player = PLAYER_SCENE.instantiate()
	add_child(player)
	player.global_position = Vector2(300, 300)
	
	var key = KEY_SCENE.instantiate()
	add_child(key)
	key.global_position = Vector2(1000, 500)
	
	var button = BUTTON_SCENE.instantiate()
	add_child(button)
	button.global_position = Vector2(500, 60)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
