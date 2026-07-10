extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup

func _ready() -> void:
	dialog_box.dialog_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You get a message. Dinner at Ana's place."},
		{"speaker": "NARRATOR", "text": "In the kitchen, you're making dinner together."},
		{"speaker": "NARRATOR", "text": "Warm light, flowers everywhere."},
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
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Show me again?"},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Adjust your grip without comment, keep chopping"},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Why do you always have to correct me? I think I'm doing great."}
	])

func _on_chopping_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_dinner_intro([
				{"speaker": "NARRATOR", "text": "Ana laughs too. She shows you twice."}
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
				{"speaker": "NARRATOR", "text": "Ana lights up. You talk."}
			])
		"B":
			GameState.modify_toxicity(-1)
			_show_night_end([
				{"speaker": "NARRATOR", "text": "She explains it. The conversation is practical, not warm. Business talk."}
			])
		"C":
			GameState.modify_toxicity(2)
			_show_night_end([
				{"speaker": "NARRATOR", "text": "Ana stops talking. The mood shifts. Night ends early."}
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
			{"speaker": "NARRATOR", "text": "You smile."}
		]
	elif GameState.toxicity <= 2:
		return [
			{"speaker": "NARRATOR", "text": "It's time for you to go home."},
			{"speaker": "NARRATOR", "text": "Ana doesn't say anything. No smile. Just a wave."},
			{"speaker": "ANA", "text": "Bye, bye."}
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
		{"speaker": "NARRATOR", "text": "You leave. The screen holds on you for a moment."},
		{"speaker": "NARRATOR", "text": "You're standing alone in the light of the building. The light goes off."}
	])

func _on_scene_finished() -> void:
	get_tree().change_scene_to_file("res://Scenes/home.tscn")
