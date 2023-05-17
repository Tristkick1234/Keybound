extends Area2D

const PRESSED_TEXTURE = preload("res://img/pressed_button.png")
const UNPRESSED_TEXTURE = preload("res://img/unpressed_button.png")

var pressed = false

var texture = UNPRESSED_TEXTURE

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if pressed:
		texture = PRESSED_TEXTURE
	else:
		texture = UNPRESSED_TEXTURE
	$Sprite2D.texture = texture


func _on_area_entered(area):
	if "Player" in area.name:
		if not pressed:
			pressed = true
			$pressed_sound.play()  # Also plays in the collision in the player scirpt
