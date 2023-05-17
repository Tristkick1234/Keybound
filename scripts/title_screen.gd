extends Control

var accepting_input: bool = true

var current_name: String

# Called when the node enters the scene tree for the first time.
func _ready():
	$title_image/anim.play("title_image_anim")
	$cover.modulate = Color8(255, 255, 255, 255)
	$cover/AnimationPlayer.play("anim")
	$CheckButton.button_pressed = Globals.is_multiplayer
	if Globals.player_name != "":
		$name_box.text = Globals.player_name
#	$request.request_completed.connect(func (result, response_code, headers, body):
#		var json = JSON.parse_string(body.get_string_from_utf8())
#		print(json["quote"])
#	)
#	$request.request("https://api.kanye.rest/")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func _on_start_game_button_button_up():
	if accepting_input:
		if $name_box.text != "":
			$Camera2D/camera_zoom.play("camera_start")
			Globals.player_name = $name_box.text
			$name_box.editable = false
			accepting_input = false
		else:
			$name_box.add_theme_color_override("font_placeholder_color", Color8(255, 0, 0, 100))

func _on_appearance_button_button_up():
	if accepting_input:
		if $name_box.text != "":
			Globals.player_name = $name_box.text
		$Camera2D/camera_zoom.play("camera_appearance")
		accepting_input = false

func _on_leaderboard_button_button_up():
	if accepting_input:
		if $name_box.text != "":
			Globals.player_name = $name_box.text
		$Camera2D/camera_zoom.play("camera_leaderboard")
		accepting_input = false

func _on_camera_zoom_animation_finished(anim_name):
	$cover.visible = true
	$cover.modulate = Color8(255, 255, 255)
	$cover.global_position = Vector2.ZERO
	match anim_name:
		"camera_start":
			get_tree().change_scene_to_file("res://scenes/transition_scene.scn")
		"camera_appearance":
			get_tree().change_scene_to_file("res://scenes/appearance.scn")
		"camera_leaderboard":
			get_tree().change_scene_to_file("res://scenes/leaderboard.scn")
		"camera_credits":
			get_tree().change_scene_to_file("res://scenes/credits.scn")

func _on_multiplayer_button_toggled(button_pressed):
	Globals.is_multiplayer = button_pressed

func _on_credits_button_button_up():
	if accepting_input:
		if $name_box.text != "":
			Globals.player_name = $name_box.text
		$Camera2D/camera_zoom.play("camera_credits")
		accepting_input = false

