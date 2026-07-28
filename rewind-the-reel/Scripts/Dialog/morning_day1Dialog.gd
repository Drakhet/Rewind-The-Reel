extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var alarm_off_button: Button = $AlarmOffButton
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var slideshow_image: TextureRect = $UI/SlideshowImage
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer



var slides: Array[Texture2D] = []
var current_slide: int = 0
var slideshow_active: bool = false

func _ready() -> void:
	DayManager.change_day1()
	DayManager.change_time_day()
	GameState.reset_day_toxicity()
	alarm_off_button.visible = false
	slideshow_image.visible = false

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "7:14 AM. The alarm goes off."},
		{"speaker": "NARRATOR", "text": "The room is a mess. Clothes on the floor, a half read book on the nightstand."},
		{"speaker": "NARRATOR", "text": "You take the phone into your hands."},
		{"speaker": "ANA", "text": "A few of my friends and me are at the cafe, You should join us."}
	])

	alarm.play()

func _on_intro_dialog_finished() -> void:
	alarm_off_button.visible = true
	alarm_off_button.pressed.connect(_on_alarm_off_pressed)

func _on_alarm_off_pressed() -> void:
	alarm.stop()
	alarm_off_button.hide()
	audio_stream_player.play()


	choice_popup.option_selected.connect(_on_morning_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Don't scroll, reply to your girlfriend's text."},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Check the text, like it, scroll for a short time."},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Start scrolling and don't reply to the text."}
	])

func _on_morning_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "Mark replies to the text. A thoughtful response whishing a good morning"},
				{"speaker": "NARRATOR", "text": "Your day starts quietly and you're feeling full of energy."}
			])
		"B":
			GameState.modify_toxicity(1)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You check the text, you send a like and scroll for a short while."},
				{"speaker": "NARRATOR", "text": "Five minutes pass. Just your average morning."},
			])
		"C":
			GameState.modify_toxicity(2)
			_start_slideshow()

func _start_slideshow() -> void:
	slides.clear()
	for i in range(1, 5):
		slides.append(load("res://Art/Slide Shows/Day1/%d.png" % i))

	current_slide = 0
	slideshow_active = true
	slideshow_image.visible = true
	slideshow_image.texture = slides[current_slide]

func _input(event: InputEvent) -> void:
	if slideshow_active and event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_advance_slideshow()

func _advance_slideshow() -> void:
	current_slide += 1

	if current_slide >= slides.size():
		slideshow_active = false
		slideshow_image.visible = false
		_show_result_dialog([
			{"speaker": "NARRATOR", "text": "You scroll through videos, minutes seem to pass without you realising it..."},
			{"speaker": "NARRATOR", "text": "Videos about confidence. About not being available. About being the prize."},
			{"speaker": "NARRATOR", "text": "High value men don't arrange their life for anyone."},
			{"speaker": "NARRATOR", "text": "You ended up scrolling for an hour."},
			{"speaker": "NARRATOR", "text": "Your girlfriend's text sits there, unanswered."},
			{"speaker": "ANA", "text": "Hello?"},
			{"speaker": "ANA", "text": "Hello? Are you coming to the Cafe?"}
		])
	else:
		slideshow_image.texture = slides[current_slide]

func _show_result_dialog(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_result_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_dialog_finished() -> void:
	get_tree().change_scene_to_file("res://Scenes/Everyday Scenes/home.tscn")
