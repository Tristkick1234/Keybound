extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	$level_number_label.text = str(Globals.current_level)
	
	if Globals.current_level == 0:
		EasyMusic.start()
	
	if Globals.current_level == 5:
		EasyMusic.fadeout()
		MediumMusic.start()
	
	if Globals.current_level == 12:
		Globals.final_time = int((Time.get_ticks_msec() - Globals.game_start_time) / 1000) - 1
		get_tree().change_scene_to_file("res://scenes/game_end.scn")
	else:
		$animation.get_animation("animation").track_set_key_value(0, 1, Color8(255, 255 - (25 * Globals.current_level), 255 - (25 * Globals.current_level)))
		$animation.get_animation("animation").track_set_key_value(0, 2, Color8(255, 255 - (25 * Globals.current_level), 255 - (25 * Globals.current_level)))
		$animation.play("animation")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func _on_timer_timeout():
	get_tree().change_scene_to_file("res://level_{n}.scn".format({'n': Globals.current_level}))
