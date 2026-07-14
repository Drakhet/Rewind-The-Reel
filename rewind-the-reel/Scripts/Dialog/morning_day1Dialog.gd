extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var alarm_off_button: Button = $AlarmOffButton
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var dialog_box: DialogBox = $UI/DialogBox

func _ready() -> void:
	GameState.reset_day_toxicity()
	alarm_off_button.visible = false

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "7:14 AM. The alarm goes off."},
		{"speaker": "NARRATOR", "text": "The room is a mess. Clothes on the floor, gym bag by the door, a half read book on the nightstand."},
		{"speaker": "NARRATOR", "text": "You take the phone into your hands"}
	])

	alarm.play()

func _on_intro_dialog_finished() -> void:
	alarm_off_button.visible = true
	alarm_off_button.pressed.connect(_on_alarm_off_pressed)

func _on_alarm_off_pressed() -> void:
	alarm.stop()
	alarm_off_button.hide()

	choice_popup.option_selected.connect(_on_morning_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Don't scroll, reply to your girlfriend's text"},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Check the message, like it, scroll for a short time"},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Start scrolling and don't reply to the message"}
	])

func _on_morning_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "Mark replies to the text. A thoughtfull response whishing a good morning"},
				{"speaker": "NARRATOR", "text": "Your day starts quietly and you're feeling full of energy."}
			])
		"B":
			GameState.modify_toxicity(1)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You check the text, you send a like and scroll for a short while."},
				{"speaker": "NARRATOR", "text": "Five minutes pass. Just your average morning morning."}
			])
		"C":
			GameState.modify_toxicity(2)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You scroll through videos, minutes seem to pass without you realising it..."},
				{"speaker": "NARRATOR", "text": "Videos about confidence. About not being available. About being the prize."},
				{"speaker": "NARRATOR", "text": "High value men don't arrange their life for anyone."},
				{"speaker": "NARRATOR", "text": "Already it's been an hour and you have to rush to get to work, no morning cofee or breakfast"},
				{"speaker": "NARRATOR", "text": "Your girlfriend's text sits there, unanswered."},
				{"speaker": "ANA", "text": "Hello?"}
			])

func _show_result_dialog(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_result_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_dialog_finished() -> void:
	get_tree().change_scene_to_file("res://Scenes/Dialogs Day 1/cafeDialog.tscn")
