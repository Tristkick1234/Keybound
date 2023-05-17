extends Node2D

const PLAYER_SCENE = preload("res://scenes/player.scn")
const KEY_SCENE = preload("res://scenes/key.scn")
const BUTTON_SCENE = preload("res://scenes/button.scn")
const PLAYER_SPAWN_POINT = Vector2(93, 93)

var key

var buttons = []

var button_locations = [
	Vector2(92, 92),
	Vector2(92, 556),
	Vector2(1060, 92),
	Vector2(1060, 556)
]

var all_buttons_pressed = false

var processing_for_buttons = true

# Called when the node enters the scene tree for the first time.
func _ready():
	$background_rotate_animation.play("spinning_background")
	$player_spawn.position = PLAYER_SPAWN_POINT
	$cover.set_visible(true)
	$Control2/hint/anim.play("strobe")
	$cover/transition.play("transition")
	if Globals.is_multiplayer:
		$Control2/hint.text = "[center]use e or / to phase through purple walls.[/center]"
	else:
		$Control2/hint.text = "[center]use e to phase through purple walls.[/center]"
	
	var player1 = PLAYER_SCENE.instantiate()
	add_child(player1)
	player1.global_position = $player_spawn/spawn_point.global_position
	player1.spawn_point = $player_spawn/spawn_point.global_position
	player1.set_collision_layer_value(Globals.PLAYER_COLLISION_LAYER, true)
	player1.phase_wall_coords = [Vector2(520, 267), Vector2(610, 363)]
	
	if Globals.is_multiplayer:
		var player2 = PLAYER_SCENE.instantiate()
		player2.player2 = true
		add_child(player2)
		player2.global_position = $player_spawn/spawn_point.global_position
		player2.spawn_point = $player_spawn/spawn_point.global_position
		player2.set_collision_layer_value(Globals.PLAYER_COLLISION_LAYER, true)
		player2.phase_wall_coords = [Vector2(520, 267), Vector2(610, 363)]
	
	key = KEY_SCENE.instantiate()
	add_child(key)
	key.global_position = $key_spawn.global_position
	key.reset_animations($key_spawn.global_position)

	for i in button_locations:
		var button = BUTTON_SCENE.instantiate()
		add_child(button)
		button.global_position = i
		buttons.append(button)
	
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
