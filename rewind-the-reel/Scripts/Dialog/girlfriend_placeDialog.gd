extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup

func _ready() -> void:
	dialog_box.dialog_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You get a message. Dinner at Ana's place."},
		{"speaker": "NARRATOR", "text": "In the kitchen, you're making dinner together."},
		{"speaker": "NARRATOR", "text": "Warm light, flowers everywhere."},
		{"speaker": "ANA", "text": "Hey!"},
		{"speaker": "ANA", "text": "I'm so glad we get to do this together!"},
		{"speaker": "ANA", "text": "Can you help me out in the kitchen?"},
		{"speaker": "NARRATOR", "text": "Ana hands you a knife and a cutting board. Vegetables already washed."},
		{"speaker": "ANA", "text": "Cut the onions, thin slices, not chunks."}
	])

func _on_intro_finished() -> void:
	dialog_box.dialog_finished.connect(_on_chopping_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You start chopping. The cut is too thick."},
		{"speaker": "NARRATOR", "text": "Ana watches for a moment, then guides your hand."}
	])

func _on_chopping_dialog_finished() -> void:
	choice_popup.option_selected.connect(_on_chopping_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "You didn't quite get it, ask her to show you again"},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Adjust your grip without comment, keep chopping"},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Complain how she always has to correct you"}
	])

func _on_chopping_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_dinner_intro([
				{"speaker": "NARRATOR", "text": "Ana laughs too. She shows you again and you improve."}
			])
		"B":
			GameState.modify_toxicity(0)
			_show_dinner_intro([
				{"speaker": "NARRATOR", "text": "You keep cooking together"}
			])
		"C":
			GameState.modify_toxicity(2)
			_show_dinner_intro([
				{"speaker": "NARRATOR", "text": "Ana doesn't push it."},
				{"speaker": "NARRATOR", "text": "She looks like she's about to cry, but she doesn't."}
			])

func _show_dinner_intro(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_dinner_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_dinner_intro_finished() -> void:
	dialog_box.dialog_finished.connect(_on_phone_moment_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You have dinner together"},
		{"speaker": "NARRATOR", "text": "Your phone buzzes. Ana is talking about applying for a better job."},
		{"speaker": "ANA", "text": "So like I was telling you before, I just got this amazing opp-"},
		{"speaker": "NARRATOR", "text": "You take your phone out."},
		{"speaker": "ANA", "text": "I would appreciate it if you listened to me. This is important."}
	])

func _on_phone_moment_finished() -> void:
	choice_popup.option_selected.connect(_on_phone_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Put the phone away. I'm sorry. You should go for it, I'm proud of you."},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Yeah, just checking something quick. What role are you applying for?"},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Is it a crime to check my phone? You check yours all the time too."}
	])

func _on_phone_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_night_end([
				{"speaker": "NARRATOR", "text": "Ana lights up. She exictedly talks about the job. You both talk about your dream jobs."}
			])
		"B":
			GameState.modify_toxicity(-1)
			_show_night_end([
				{"speaker": "NARRATOR", "text": "She explains it. She feels like you aren't really interested in what she's saying."}
			])
		"C":
			GameState.modify_toxicity(2)
			_show_night_end([
				{"speaker": "NARRATOR", "text": "Ana stops talking. The mood shifts. You eat without having a conversation, just a few words here and there..."}
			])

func _show_night_end(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_night_end_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_night_end_finished() -> void:
	dialog_box.dialog_finished.connect(_on_farewell_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_farewell_lines())

func _get_farewell_lines() -> Array[Dictionary]:
	if GameState.toxicity <= -3:
		return [
			{"speaker": "NARRATOR", "text": "It's time for you to go home."},
			{"speaker": "NARRATOR", "text": "Ana turns her face to you."},
			{"speaker": "ANA", "text": "Tonight was very nice. I like spending time with you."},
			{"speaker": "NARRATOR", "text": "She gives you a loving hug and a kiss on the cheek"},
			{"speaker": "NARRATOR", "text": "You're happy."}
		]
	elif GameState.toxicity <= 2:
		return [
			{"speaker": "NARRATOR", "text": "It's time for you to go home."},
			{"speaker": "NARRATOR", "text": "Ana doesn't say much. Only a slight smile and a wave goodbye."},
			{"speaker": "ANA", "text": "Bye, talk to you tomorrow."}
		]
	else:
		return [
			{"speaker": "NARRATOR", "text": "It's time for you to go home."},
			{"speaker": "NARRATOR", "text": "No smile. No wave."},
			{"speaker": "NARRATOR", "text": "You're just standing at the door. She closes it."}
		]

func _on_farewell_finished() -> void:
	dialog_box.dialog_finished.connect(_on_scene_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You leave. You keep thinking about how you parted ways tonight."},
		{"speaker": "NARRATOR", "text": "You're standing alone in the light of the building. The light goes off."}
	])

func _on_scene_finished() -> void:
	get_tree().change_scene_to_file("res://Scenes/Components/Diary.tscn")
