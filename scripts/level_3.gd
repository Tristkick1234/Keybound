extends Node2D

const PLAYER_SCENE = preload("res://scenes/player.scn")
const KEY_SCENE = preload("res://scenes/key.scn")
const BUTTON_SCENE = preload("res://scenes/button.scn")
const PLAYER_SPAWN_POINT = Vector2(93, 93)

var key

var player1

var buttons = []
var button_locations = [
	Vector2(547, 294)
]

var all_buttons_pressed = false

var processing_for_buttons = true

# Called when the node enters the scene tree for the first time.
func _ready():
	$background_rotate_animation.play("spinning_background")
	$player_spawn.position = PLAYER_SPAWN_POINT
	$cover/transition.play("transition")
	$Control2/hint/anim.play("strobe")
	$cover.set_visible(true)
	
	player1 = PLAYER_SCENE.instantiate()
	add_child(player1)
	player1.global_position = $player_spawn/spawn_point.global_position
	player1.spawn_point = $player_spawn/spawn_point.global_position
	
	if Globals.is_multiplayer:
		var player2 = PLAYER_SCENE.instantiate()
		player2.player2 = true
		add_child(player2)
		player2.global_position = $player_spawn/spawn_point.global_position
		player2.spawn_point = $player_spawn/spawn_point.global_position
	
	key = KEY_SCENE.instantiate()
	add_child(key)
	key.global_position = $key_spawn.global_position
	key.reset_animations($key_spawn.global_position)
	
	for i in button_locations:
		var b = BUTTON_SCENE.instantiate()
		add_child(b)
		b.global_position = i
		buttons.append(b)
	
	if len(buttons) == 0:
		all_buttons_pressed = true
		key.locked = false
		processing_for_buttons = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if processing_for_buttons:
		key.locked = false
		for b in buttons:
			if not b.pressed:
				key.locked = true
