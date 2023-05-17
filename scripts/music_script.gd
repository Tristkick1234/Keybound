extends AudioStreamPlayer

var _fadein: bool = false
var _fadeout: bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	volume_db = -80


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if _fadein:
		if volume_db <= -1:
			volume_db += 1
	if _fadeout:
		volume_db -= 1
		
func start():
	play()
	_fadein = true

func fadeout():
	_fadein = false
	_fadeout = true
