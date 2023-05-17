extends Control

var DEFAULT_TEXTURE = preload("res://img/default_sprite_selection.png")

var SPRITE_OPTIONS_SCENE = preload("res://scenes/sprite_options.scn")
var choosing_player2: bool = false

var sprite_options = []

var textures = []

var START_POS = Vector2(95, 238)

var default_texture

# Called when the node enters the scene tree for the first time.
func _ready():
	$cover/AnimationPlayer.play("anim")
	$current_sprite.scale = Vector2(2.5, 2.5)
	if Globals.is_multiplayer:
		$player_2_switch.visible = true
	else:
		$player_2_switch.visible = false
	for i in range(20):
		var sp = SPRITE_OPTIONS_SCENE.instantiate()
		sp.connect("clicked", Callable(self, "option_clicked"))
		sp.get_node("sprite").texture = DEFAULT_TEXTURE
		get_parent().add_child.call_deferred(sp)
		sprite_options.append(sp)
		sp.global_position = START_POS + Vector2((i % 5) * 100, round(i / 5) * 100)

	for i in range(17):
		var s = "res://img/players/player_1/appearance_options/appr_{n}.png".format({'n': i})
		textures.append(load(s))
		
	for i in len(textures):
		#sprite_options[i].get_node("sprite").texture = textures[i]
		default_texture = sprite_options[i].get_node("sprite").texture
		sprite_options[i].scale = Vector2(1.5, 1.5)
		sprite_options[i].get_node("sprite").texture = textures[i]
		sprite_options[i].get_node("sprite").texture_filter = TEXTURE_FILTER_LINEAR
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if choosing_player2:
		$current_sprite.texture = Globals.player_2_sprite
	else:
		$current_sprite.texture = Globals.player_1_sprite
	$current_sprite.texture_filter = TEXTURE_FILTER_NEAREST
	
func option_clicked(tex):
	if choosing_player2:
		Globals.player_2_sprite = tex
	else:
		Globals.player_1_sprite = tex

#$current_sprite.scale = Vector2(2.5, 2.5)
#for i in range(20):
#	var sp = Sprite2D.new()
#	sp.texture = DEFAULT_TEXTURE
#	sp.scale = Vector2(0.25, 0.25)
#	get_parent().add_child.call_deferred(sp)
#	sprite_options.append(sp)
#	sp.global_position = START_POS + Vector2((i % 5) * 100, round(i / 5) * 100)
#
#for i in range(5):
#	var str = "res://img/players/player_1/appearance_options/appr_{n}.png".format({'n': i})
#	textures.append(load(str))
#
#for i in len(textures):
#	sprite_options[i].texture = textures[i]
#	sprite_options[i].scale = Vector2(0.4, 0.4)

func anim_fin(_n):
	$cover.global_position = Vector2.ZERO
	$cover.modulate = Color8(255, 255, 255, 255)
	for s in sprite_options:
		s.get_node("sprite").texture = default_texture
		s.get_node("sprite").modulate = Color8(0, 0, 0, 0)
	get_tree().change_scene_to_file("res://scenes/title_screen.scn")

func _on_return_button_button_up():
	$cover/AnimationPlayer.animation_finished.connect(Callable(self, "anim_fin"))
	$cover/AnimationPlayer.play_backwards("anim")


func _on_player2_button_toggled(button_pressed):
	choosing_player2 = button_pressed
