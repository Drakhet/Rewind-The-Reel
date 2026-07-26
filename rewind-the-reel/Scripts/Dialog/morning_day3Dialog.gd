extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var alarm_off_button: Button = $AlarmOffButton
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var slideshow_image: TextureRect = $UI/SlideshowImage
@export var next_scene: StringName = &""
var slides: Array[Texture2D] = []
var current_slide: int = 0
var slideshow_active: bool = false

func _ready() -> void:
	DayManager.change_day3()
	DayManager.change_time_day()
	alarm_off_button.visible = false
	GameState.reset_day_toxicity()
	slideshow_image.visible = false

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_intro_lines())

	alarm.play()

func _get_intro_lines() -> Array[Dictionary]:
	if GameState.toxicity <= -3:
		return [
			{"speaker": "NARRATOR", "text": "You wake up to a message."},
			{"speaker": "ANA", "text": "Morning! Hope you slept well, can't wait to see you later."},
			{"speaker": "NARRATOR", "text": "You have 9 recommended reels!"}
		]
	elif GameState.toxicity <= 2:
		return [
			{"speaker": "NARRATOR", "text": "You wake up to a short message."},
			{"speaker": "ANA", "text": "Morning."},
			{"speaker": "NARRATOR", "text": "You have 9 recommended reels!"}
		]
	else:
		return [
			{"speaker": "NARRATOR", "text": "No new text messages."},
			{"speaker": "NARRATOR", "text": "You have 9 recommended reels!"}
		]

func _on_intro_dialog_finished() -> void:
	alarm_off_button.visible = true
	alarm_off_button.pressed.connect(_on_alarm_off_pressed)

func _on_alarm_off_pressed() -> void:
	alarm.stop()
	alarm_off_button.hide()

	choice_popup.option_selected.connect(_on_morning_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Text Ana. Have breakfast. Send a longer message."},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Just: 'Mornin'. Scroll for 15 minutes."},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Watch videos for an hour. Don't text Ana."}
	])

func _on_morning_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You sit down for breakfast and type out a proper message to Ana."},
				{"speaker": "ANA", "text": "That's sweet. Have a good workout."}
			])
		"B":
			GameState.modify_toxicity(1)
			_show_result_dialog([
				{"speaker": "NARRATOR", "text": "You type out a quick 'Mornin' and scroll for 15 minutes before getting up."},
				{"speaker": "ANA", "text": "👍"}
			])
		"C":
			GameState.modify_toxicity(2)
			_start_slideshow()
			

func _start_slideshow() -> void:
	slides.clear()
	for i in range(1, 5):
		slides.append(load("res://Art/Slide Shows/Day3/%d.png" % i))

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
				{"speaker": "NARRATOR", "text": "An hour flies by."},
				{"speaker": "NARRATOR", "text": "She's been 'busy' for three days. That's a test. Don't chase."},
				{"speaker": "NARRATOR", "text": "The gym is the only relationship that never lets you down."},
				{"speaker": "NARRATOR", "text": "Women are so performative at the gym, taking pictures and not having proper form."},
				{"speaker": "NARRATOR", "text": "Instead of going to the gym, women should go to the kitchen."},
				{"speaker": "NARRATOR", "text": "You close the app. You never texted Ana."}
		])
	else:
		slideshow_image.texture = slides[current_slide]

func _show_result_dialog(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_result_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_dialog_finished() -> void:
	SceneLoader.load_scene(next_scene)
