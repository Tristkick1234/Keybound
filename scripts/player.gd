extends Area2D

signal hit_moving_wall(name)

signal game_ended

var DEFAULT_TEXTURE = preload("res://img/players/player_1/player_1.png")
var PHASING_TEXTURE = preload("res://img/players/player_1/player_1_phasing.png")

const SPEED = 400
const TOP_LEFT = Vector2(31, 31)
const BOTTOM_RIGHT = Vector2(1121, 617)
@onready var SIZE = $Sprite2D.texture.get_size() * $Sprite2D.scale
var key

var player2: bool = false

var spawn_point

var accepting_input = true

var set_key = false

var phasing = false

var played_phase_sfx: bool = false

var phase_wall_coords = [Vector2.ZERO, Vector2.ZERO]
# Vector2(x1, y1), Vector2(x2, y2)

# Called when the node enters the scene tree for the first time.
func _ready():
	if player2:
		DEFAULT_TEXTURE = Globals.player_2_sprite
	else:
		DEFAULT_TEXTURE = Globals.player_1_sprite

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if accepting_input:
		if not player2:
			if Input.get_action_strength("player_1_up"):
				global_position.y -= SPEED * delta
			if Input.get_action_strength("player_1_down"):
				global_position.y += SPEED * delta
			if Input.get_action_strength("player_1_left"):
				global_position.x -= SPEED * delta
			if Input.get_action_strength("player_1_right"):
				global_position.x += SPEED * delta
			if Input.get_action_strength("player_1_phase"):
				set_collision_mask_value(2, false)
				phasing = true
				$Sprite2D.texture = PHASING_TEXTURE
				if not played_phase_sfx:
					$phase.play()
					played_phase_sfx = true
			else:
				set_collision_mask_value(2, true)
				phasing = false
				$Sprite2D.texture = DEFAULT_TEXTURE
				played_phase_sfx = false
				
		elif player2:
			if Input.get_action_strength("player_2_up"):
				global_position.y -= SPEED * delta
			if Input.get_action_strength("player_2_down"):
				global_position.y += SPEED * delta
			if Input.get_action_strength("player_2_left"):
				global_position.x -= SPEED * delta
			if Input.get_action_strength("player_2_right"):
				global_position.x += SPEED * delta
			if Input.get_action_strength("player_2_phase"):
				set_collision_mask_value(2, false)
				phasing = true
				$Sprite2D.texture = PHASING_TEXTURE
			else:
				set_collision_mask_value(2, true)
				phasing = false
				$Sprite2D.texture = DEFAULT_TEXTURE

func _on_area_entered(area):
	handle_border_collision(area.name)
	
	if area.name == "Button":
		if not area.pressed:
			area.pressed = true
			area.get_node("pressed_sound").play()  # Have to play it here was well for some reason
	if area.name == "Key":
		if not area.locked:
			accepting_input = false
			area.collected = true
			Globals.current_level += 1
			get_parent().get_node("cover").get_node("transition").play_backwards("transition")
			area.get_node("fade_out").play("fade_out")
			get_parent().get_node("cover").get_node("transition").connect("animation_finished", Callable(self, "advance_scene"))
			

	if "wall" in area.name:
		if area.has_meta("phase_wall"):
			if area.get_meta("phase_wall"):
				var already_moved = false
				if not phasing:
					if "top" in area.name and not already_moved:
						if "in" in area.name:
							global_position.y = phase_wall_coords[0][1] + 30 + SIZE[1] / 1
							already_moved = true
						elif "out" in area.name: 
							global_position.y = phase_wall_coords[0][1] - SIZE[1] / 1
							already_moved = true
					if "bottom" in area.name and not already_moved:
						if "in" in area.name:
							global_position.y = phase_wall_coords[1][1] - SIZE[1] / 1
							already_moved = true
						elif "out" in area.name:
							global_position.y = phase_wall_coords[1][1] + 20 + SIZE[1] / 1
							already_moved = true
					if "left" in area.name and not already_moved:
						if "in" in area.name:
							global_position.x = phase_wall_coords[0][0] + 20 + SIZE[0] / 1
							already_moved = true
						elif "out" in area.name:
							global_position.x = phase_wall_coords[0][0] - SIZE[0] / 1
							already_moved = true
					if "right" in area.name and not already_moved:
						if "in" in area.name:
							global_position.x = phase_wall_coords[1][0] - SIZE[0] / 1
							already_moved = true
						elif "out" in area.name:
							global_position.x = phase_wall_coords[1][0] + 20 + SIZE[0] / 1
							already_moved = true
					
					if area.name == "wall_bottom" and not already_moved:
						global_position.y = 340 + SIZE[1] / 2
					if area.name == "wall_top" and not already_moved:
						global_position.y = 319 - SIZE[1] / 2
				
		else:
			global_position = spawn_point
			if "moving_wall" in area.name:
				hit_moving_wall.emit(area.name)
		

func handle_border_collision(aname):
	match aname:
		"border_top":
			global_position.y = BOTTOM_RIGHT[1] - (SIZE[1] / 2)
			$teleport.play()
		"border_bottom":
			global_position.y = TOP_LEFT[1] + (SIZE[1] / 2)
			$teleport.play()
		"border_left":
			global_position.x = BOTTOM_RIGHT[0] - (SIZE[0] / 2) - 1
			$teleport.play()
		"border_right":
			global_position.x = TOP_LEFT[0] + (SIZE[0] / 2) + 1
			$teleport.play()

func advance_scene(_x):
	get_tree().change_scene_to_file("res://scenes/transition_scene.scn")
