extends Node

const WORLD_COLLISION_LAYER = 1
const WALLS_COLLISION_LAYER = 2
const PLAYER_COLLISION_LAYER = 3

const URL_SINGLE := "https://firestore.googleapis.com/v1/projects/keyboundleaderboard/databases/(default)/documents/scores"
const URL_MULTI = "https://firestore.googleapis.com/v1/projects/keyboundleaderboard/databases/(default)/documents/scores_multiplayer"

var is_multiplayer: bool = false
var player_2_sprite = preload("res://img/players/player_2/player_2.png")

var player_1_sprite = preload("res://img/players/player_1/player_1.png")

var player_name: String = ""

var current_level = 0

var game_start_time = 0

var game_active: bool = false

var final_time: int = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("debug_action"):
		current_level += 1
		get_tree().change_scene_to_file("res://scenes/transition_scene.scn")
