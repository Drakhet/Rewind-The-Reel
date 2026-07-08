extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var alarm_off_button: Button = $AlarmOffButton
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var dialog_box: DialogBox = $UI/DialogBox

func _ready() -> void:
	alarm_off_button.visible = false

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		"7:14 AM. The alarm goes off.",
		"The room is a mess — clothes on the floor, gym bag by the door, a half-read book on the nightstand.",
		"The phone is right there."
	])

	alarm.play()

	alarm_off_button.pressed.connect(_on_alarm_off_pressed)

func _on_intro_dialog_finished() -> void:
	alarm_off_button.visible = true

func _on_alarm_off_pressed() -> void:
	alarm.stop()
	alarm_off_button.hide()

	choice_popup.option_selected.connect(_on_morning_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Take the time to reply thoughtfully "},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Check the text, like it and scroll briefly"},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Scroll for an hour and ignore her text"}
	])

func _on_morning_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_result_dialog([
				"Mark replies to the text, not just a good morning, but real words.",
			])
		"B":
			GameState.modify_toxicity(1)
			_show_result_dialog([
				"Mark checks the message, likes it, and scrolls for a short while.",
				"Five minutes pass. Normal morning."
			])
		"C":
			GameState.modify_toxicity(2)
			_show_result_dialog([
				"Mark scrolls. An hour passes without him noticing.",
				"Videos about confidence. About not being available. About being the prize.",
				"\"High value men don't arrange their life for anyone.\"",
				"The girlfriend's text sits there, unanswered.",
				"A follow-up arrives: \"Hello?\""
			])

func _show_result_dialog(lines: Array[String]) -> void:
	dialog_box.dialog_finished.connect(_on_result_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_dialog_finished() -> void:
	go_to_next_scene()

func go_to_next_scene() -> void:
	get_tree().change_scene_to_file("res://Scenes/home.tscn")
