extends Node2D

const PLAYER_SCENE = preload("res://scenes/player.scn")
const KEY_SCENE = preload("res://scenes/key.scn")
const BUTTON_SCENE = preload("res://scenes/button.scn")
const PLAYER_SPAWN_POINT = Vector2(93, 93)

var key

var buttons = []

var all_buttons_pressed = false

var processing_for_buttons = true

# Called when the node enters the scene tree for the first time.
func _ready():
	$background_rotate_animation.play("spinning_background")
	$player_spawn.position = PLAYER_SPAWN_POINT
	$cover.set_visible(true)
	$cover/transition.play("transition")
	$Control2/hint/anim.play("strobe")
	if Globals.is_multiplayer:
		$Control2/hint.text = "[center]use wasd or arrow keys to move. collect the keys.[/center]
								[center]you are now keybound.[/center]"
	else:
		$Control2/hint.text = "[center]use wasd to move. collect the keys.[/center]
								[center]you are now keybound.[/center]"
	Globals.game_active = true
	Globals.game_start_time = Time.get_ticks_msec()
	
	var player1 = PLAYER_SCENE.instantiate()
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
	
	for i in range(0, 0):
		var button = BUTTON_SCENE.instantiate()
		add_child(button)
		button.global_position = Vector2(500 + (i * 50), 60 + (i * 10))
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
