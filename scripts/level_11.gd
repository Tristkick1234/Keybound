extends Node2D

const PLAYER_SCENE = preload("res://scenes/player.scn")
const KEY_SCENE = preload("res://scenes/key.scn")
const BUTTON_SCENE = preload("res://scenes/button.scn")
const MOVING_WALL_SCENE = preload("res://scenes/moving_wall.scn")
const PLAYER_SPAWN_POINT = Vector2(93, 93)

var key

var player2

var buttons = []

var button_locations = [
	Vector2(1082, 466),
	Vector2(70, 466),
	Vector2(70, 256),
	Vector2(1082, 256)
]

var moving_walls = []

var moving_walls_locations = [
	Vector2(476, 324),
	Vector2(576, 324)
]

var all_buttons_pressed = false

var processing_for_buttons = true

# Called when the node enters the scene tree for the first time.
func _ready():
	$background_rotate_animation.play("spinning_background")
	$player_spawn.position = PLAYER_SPAWN_POINT
	$cover.set_visible(true)
	
	var player1 = PLAYER_SCENE.instantiate()
	add_child(player1)
	player1.global_position = $player_spawn/spawn_point.global_position
	player1.spawn_point = $player_spawn/spawn_point.global_position
	player1.set_collision_layer_value(Globals.PLAYER_COLLISION_LAYER, true)
	player1.game_ended.connect(func (): modulate = Color8(0, 0, 0, 0))
	
	if Globals.is_multiplayer:
		player2 = PLAYER_SCENE.instantiate()
		player2.player2 = true
		add_child(player2)
		player2.global_position = $player_spawn/spawn_point.global_position
		player2.spawn_point = $player_spawn/spawn_point.global_position
		player2.set_collision_layer_value(Globals.PLAYER_COLLISION_LAYER, true)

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
		
	player1.hit_moving_wall.connect(func (_n):
		if len(buttons) != 0:
			for button in buttons:
				button.pressed = false
				key.locked = true
	)
	if Globals.is_multiplayer:
		player2.hit_moving_wall.connect(func (_n):
			if len(buttons) != 0:
				for button in buttons:
					button.pressed = false
					key.locked = true
		)
	
	
	$cover/transition.play("transition")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if processing_for_buttons:
		key.locked = false
		for b in buttons:
			if not b.pressed:
				key.locked = true
