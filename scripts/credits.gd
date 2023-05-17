extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	$cover/AnimationPlayer.play("anim")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_return_button_button_up():
	$cover/AnimationPlayer.animation_finished.connect(Callable(self, "anim_fin"))
	$cover/AnimationPlayer.play_backwards("anim")

func anim_fin(_n):
	get_tree().change_scene_to_file("res://scenes/title_screen.scn")
