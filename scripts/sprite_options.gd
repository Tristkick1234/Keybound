extends Area2D

signal clicked(texture)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

#func _on_input_event(viewport, event, shape_idx):
#	if event.is_pressed():
#		body_entered.emit()


func _on_button_button_down():
	clicked.emit($"./sprite".texture)
