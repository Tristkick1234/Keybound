extends RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready():
	bbcode_enabled = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Globals.game_active:
		text = str("[center]{t}[/center]".format(
			{'t': roundi((Time.get_ticks_msec() - Globals.game_start_time) / 1000)})
		)
