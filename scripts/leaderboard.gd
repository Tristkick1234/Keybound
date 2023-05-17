extends Control

const URL_SINGLE := "https://firestore.googleapis.com/v1/projects/keyboundleaderboard/databases/(default)/documents/scores"
const URL_MULTI = "https://firestore.googleapis.com/v1/projects/keyboundleaderboard/databases/(default)/documents/scores_multiplayer"

var singleplayer_str: String
var multiplayer_str: String

var showing_singleplayer: bool = true

# Called when the node enters the scene tree for the first time.
func _ready():
	$cover/AnimationPlayer.play("anim")
	
	$leaderboard.text = "Loading. . ."
	
	create_leaderboard_S()
	create_leaderboard_M()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if showing_singleplayer:
		$leaderboard.text = ""
		$leaderboard.text = singleplayer_str
	else:
		$leaderboard.text = ""
		$leaderboard.text = multiplayer_str

func anim_fin(_n):
	get_tree().change_scene_to_file("res://scenes/title_screen.scn")

func _on_return_button_button_up():
	$cover/AnimationPlayer.animation_finished.connect(Callable(self, "anim_fin"))
	$cover/AnimationPlayer.play_backwards("anim")

func _on_multiplayer_switch_toggled(button_pressed):
	if button_pressed:
		showing_singleplayer = false
	else:
		showing_singleplayer = true

func create_leaderboard_S():
	#Firebase.get_document("scores", $leaderboard_request)
	# Pull the leaderboard from Firestore
	var scores: Array[Array] = []
	var text_str = ""
	$leaderboard_request_s.request(URL_SINGLE)
	$leaderboard_request_s.request_completed.connect(func (result, response_code, head, body): # Lambda function
		var j = JSON.new()  # Create new JSON instance
		j.parse(body.get_string_from_utf8())  # Parses / turns the data into usable JSON
		var response = j.get_data()  # Turn data into Godot Variant
		if response.has("documents"):  # If the leaderboard isn't empty
			for en in response.documents:  # Iterates through scores
				var ns = [en.fields.name.stringValue, en.fields.score.integerValue, en.fields.date.stringValue]  # Creates list structure, which acts as a score struct
				scores.append(ns)  # Add score 'struct' to scores list
			
			scores = sort(scores)  # Sort the scores
			
			for score in scores:  # Iterate through scores
				if text_str != "":  # After the first score to be handled
					text_str = "{ts}\n{ns}".format({
						'ts': text_str,  # Add the string to the new string being added
						'ns': "{n}   {s}   {d}".format({
							'n': score[0],  # Add the name
							's': score[1],  # Add the score
							'd': score[2]   # Add the date
						})
					})
				else:
					text_str = "{ns}".format({  # For the first score
						'ns': "{n}   {s}   {d}".format({
							'n': score[0],  # Add the name
							's': score[1],  # Add the score
							'd': score[2]   # Add the date
						})
					})
			#print(text_str)
			update_singleplayer_str(text_str)
	)
	
func create_leaderboard_M():
	#Firebase.get_document("scores", $leaderboard_request)
	# Pull the leaderboard from Firestore
	var scores: Array[Array] = []
	var text_str = ""
	$leaderboard_request_m.request(URL_MULTI)
	$leaderboard_request_m.request_completed.connect(func (result, response_code, head, body): # Lambda function
		var j = JSON.new()  # Create new JSON instance
		j.parse(body.get_string_from_utf8())  # Parses / turns the data into usable JSON
		var response = j.get_data()  # Turn data into Godot Variant
		if response.has("documents"):  # If the leaderboard isn't empty
			for en in response.documents:  # Iterates through scores
				var ns = [en.fields.name.stringValue, en.fields.score.integerValue, en.fields.date.stringValue]  # Creates list structure, which acts as a score struct
				scores.append(ns)  # Add score 'struct' to scores list
			
			scores = sort(scores)  # Sort the scores
			
			for score in scores:  # Iterate through scores
				if text_str != "":  # After the first score to be handled
					text_str = "{ts}\n{ns}".format({
						'ts': text_str,  # Add the string to the new string being added
						'ns': "{n}   {s}   {d}".format({
							'n': score[0],  # Add the name
							's': score[1],  # Add the score
							'd': score[2]   # Add the date
						})
					})
				else:
					text_str = "{ns}".format({  # For the first score
						'ns': "{n}   {s}   {d}".format({
							'n': score[0],  # Add the name
							's': score[1],  # Add the score
							'd': score[2]   # Add the date
						})
					})
			#print(text_str)
			update_multiplayer_str(text_str)
	)

func sort(sub_li):  # Sorts the scores list by the score
	var l = len(sub_li)
	for i in range(0, l):
		for j in range(0, l-i-1):
			if (sub_li[j][1] > sub_li[j + 1][1]):
				var tempo = sub_li[j]
				sub_li[j] = sub_li[j + 1]
				sub_li[j + 1] = tempo
	return sub_li
	
func update_singleplayer_str(s):
	singleplayer_str = s
	
func update_multiplayer_str(s):
	multiplayer_str = s
