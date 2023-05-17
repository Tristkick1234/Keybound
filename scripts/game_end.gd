extends Control

const URL := "https://firestore.googleapis.com/v1/projects/keyboundleaderboard/databases/(default)/documents/scores"
const URL_MULTI = "https://firestore.googleapis.com/v1/projects/keyboundleaderboard/databases/(default)/documents/scores_multiplayer"

var scores: Array

var req_put: bool = false

var text_str: String = ""

# Called when the node enters the scene tree for the first time.
func _ready():
	MediumMusic.fadeout()
	CreditsMusic.start()
	$cover.set_visible(true)
	$cover/transition.play("transition")
	$GameEndBackground/modulate.play("modulate")
	$score_label.text = "{t}".format({'t': Globals.final_time})
	$cover/transition.animation_finished.connect(func (_x): $score_label/slide.play("slide"))
	if Globals.final_time > 0:
		send_leaderboard(URL_MULTI if Globals.is_multiplayer else URL, HTTPClient.METHOD_POST)
		get_tree().create_timer(2).timeout.connect(func(): 
			create_leaderboard()
		)
	else:
		create_leaderboard()

func create_leaderboard():
	#Firebase.get_document("scores", $leaderboard_request)
	# Pull the leaderboard from Firestore
	if Globals.is_multiplayer:
		$leaderboard_request.request(URL_MULTI)
	else:
		$leaderboard_request.request(URL)
	$leaderboard_request.request_completed.connect(func (result, response_code, head, body): # Lambda function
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
			$leaderboard.text = ""  # Delete the placeholder text
			$leaderboard.text = text_str  # Add the new string
	)
	
func send_leaderboard(URL: String, method: HTTPClient.Method):  # Sends the new player's score
	$leaderboard_request.request(URL,
								[],
								method,
								generate_leaderboard_entry(Globals.player_name, Globals.final_time, generate_date()))
	
func generate_leaderboard_entry(pname: String, score: int, date: String):  # Generate the structure that is sent to Firestore
	return JSON.stringify({
		"fields": {
			"name" : {
				"stringValue": pname
			},
			"date": {
				"stringValue": date
			},
			"score": {
				"integerValue": score
			}
		}
	})
	
func generate_date() -> String:
	var d = Time.get_datetime_dict_from_system()

	if d.minute < 10:  # Adds the zero for minutes less than 10
		d.minute = "0{m}".format({'m': d.minute})
	if d.hour > 11: # Since it's military time, convert to am/pm cycle
		d.minute = "{dm}pm".format({'dm': d.minute})
	else:
		d.minute = "{dm}am".format({'dm': d.minute})
	if d.hour > 12:  # Convert from military time
		d.hour -= 12

	return "{mon}-{d}-{y} {h}:{min}".format({  # Returns correct structure for date
		'mon': d.month,
		'd': d.day,
		'y': d.year,
		'h': d.hour,
		'min': d.minute
	})

func _on_leaderboard_request_request_completed(result, response_code, headers, body):
	var j = JSON.new()
	j.parse(body.get_string_from_utf8())
	var response = j.get_data()
	match response_code:  # DEBUG only
		404:
			print("Error 404: Request unsuccessful")
		200:
			print("Request successful")
			
func sort(sub_li):  # Sorts the scores list by the score
	var l = len(sub_li)
	for i in range(0, l):
		for j in range(0, l-i-1):
			if (sub_li[j][1] > sub_li[j + 1][1]):
				var tempo = sub_li[j]
				sub_li[j] = sub_li[j + 1]
				sub_li[j + 1] = tempo
	return sub_li

func _on_return_button_button_up():
	$cover/transition.speed_scale = 2
	$cover/transition.play_backwards("transition")
	CreditsMusic.fadeout()
	$cover/transition.animation_finished.connect(func (_n):
		Globals.current_level = 0
		get_tree().change_scene_to_file("res://scenes/title_screen.scn")
	)
