extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var alarm_off_button: Button = $AlarmOffButton
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var dialog_box: DialogBox = $UI/DialogBox

func _ready() -> void:
	alarm_off_button.visible = false

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "The alarm rings. Your room is still a disaster."},
		{"speaker": "NARRATOR", "text": "Yesterday's conversation with Ana sits somewhere low in your chest."},
		{"speaker": "NARRATOR", "text": "You haven't decided what to do with it yet."},
		{"speaker": "NARRATOR", "text": "Two notifications."},
		{"speaker": "ANA", "text": "Good morning. Hope todays better for u."},
		{"speaker": "NARRATOR", "text": "Ana texted first. You're not sure that means something."}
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
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Take the time to reply, put the phone down, get ready for work"},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Reply 'morning', scroll for 15 minutes"},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Scroll videos for as long as you can"}
	])

func _on_morning_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You take your time replying to the text, putting real effort and meaning behind your words."},
				{"speaker": "NARRATOR", "text": "You put the phone down and get ready for work."},
				{"speaker": "NARRATOR", "text": "You arrive early to work. Ana responds to your text."},
				{"speaker":"ANA", "text": "Have a good day at work <3"}
			])
		"B":
			GameState.modify_toxicity(1)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You reply with a simple 'morning'. You scroll for 15 minutes, then get up."},
				{"speaker": "NARRATOR", "text": "You're on autopilot. You arrive on time. Ana sees your text and likes it"}
			])
		"C":
			GameState.modify_toxicity(2)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You watch videos for 45 minutes. Alpha male content about the workplace, repackaged as professional advice."},
				{"speaker": "NARRATOR", "text": "Your coworkers are your competition. Full stop."},
				{"speaker": "NARRATOR", "text": "Stop being nice in meetings. Nice is invisible."},
				{"speaker": "NARRATOR", "text": "If you're not taking credit, someone else will."},
				{"speaker": "NARRATOR", "text": "The guys who get promoted aren't smarter than you. They're just less worried about being liked."},
				{"speaker": "NARRATOR", "text": "Accountability is what they call it when they want someone to blame. Don't be that someone."},
				{"speaker": "NARRATOR", "text": "You screenshot three of them."},
				{"speaker": "NARRATOR", "text": "You arrive at work ten minutes late."}
			])

func _show_result_dialog(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_result_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_dialog_finished() -> void:
	get_tree().change_scene_to_file("res://Scenes/office.tscn")
