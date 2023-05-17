extends Node2D

const PLAYER_SCENE = preload("res://scenes/player.scn")
const KEY_SCENE = preload("res://scenes/key.scn")
const BUTTON_SCENE = preload("res://scenes/button.scn")
const MOVING_WALL_SCENE = preload("res://scenes/moving_wall.scn")

var key

var buttons = []

var button_locations = []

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
	$Control2/hint/anim.play("strobe")
	$cover.set_visible(true)
	
	var player1 = PLAYER_SCENE.instantiate()
	add_child(player1)
	player1.global_position = $player_spawn/spawn_point.global_position
	player1.spawn_point = $player_spawn/spawn_point.global_position
	player1.set_collision_layer_value(Globals.PLAYER_COLLISION_LAYER, true)
	
	if Globals.is_multiplayer:
		var player2 = PLAYER_SCENE.instantiate()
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

	$cover/transition.play("transition")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if processing_for_buttons:
		key.locked = false
		for b in buttons:
			if not b.pressed:
				key.locked = true

#for loc in moving_walls_locations:
#	var mw = MOVING_WALL_SCENE.instantiate()
#	$walls.add_child(mw)
#	moving_walls.append(mw)
#
#for wall in moving_walls:
#	var i = moving_walls.find(wall)
#	var wloc = moving_walls_locations[i]
#	wall.set_animation(i)
#	wall.set_animation_locations(wloc, Vector2(wloc.x + 300, wloc.y))
#	if i == 1:
#		wall.set_speed(2)
