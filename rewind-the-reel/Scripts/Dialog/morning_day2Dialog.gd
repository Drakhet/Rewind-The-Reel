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
	GameState.reset_day_toxicity()
	DayManager.change_day2()
	DayManager.change_time_day()
	alarm_off_button.visible = false
	slideshow_image.visible = false

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_intro_lines())

	alarm.play()

func _get_intro_lines() -> Array[Dictionary]:
	if GameState.toxicity <= -3:
		return [
			{"speaker": "NARRATOR", "text": "The alarm rings. Your room is still a mess, but you're in a good mood."},
			{"speaker": "NARRATOR", "text": "You had a good time with Ana yesterday. You're looking forward to today."},
			{"speaker": "NARRATOR", "text": "Two notifications."},
			{"speaker": "ANA", "text": "Good morning! Hope today's just as good. <3"},
			{"speaker": "NARRATOR", "text": "7 new reels recommended. Check them out!"}
		]
	elif GameState.toxicity <= 2:
		return [
			{"speaker": "NARRATOR", "text": "The alarm rings. Your room is still a disaster. You didn't get much sleep last night."},
			{"speaker": "NARRATOR", "text": "Yesterday's conversation with Ana kept you up. It sits heavy on your chest."},
			{"speaker": "NARRATOR", "text": "You haven't decided what to do about it yet."},
			{"speaker": "NARRATOR", "text": "Two notifications."},
			{"speaker": "ANA", "text": "Good morning. Hope todays better for u."},
			{"speaker": "NARRATOR", "text": "Ana texted you first. You aren't sure if she is mad at you."},
			{"speaker": "NARRATOR", "text": "7 new reels recommended. Check them out!"}
		]
	else:
		return [
			{"speaker": "NARRATOR", "text": "The alarm rings. Your room is still a disaster."},
			{"speaker": "NARRATOR", "text": "Yesterday sits heavy on your chest, but you push it down."},
			{"speaker": "NARRATOR", "text": "One notification."},
			{"speaker": "NARRATOR", "text": "Just newly posted videos. Nothing from Ana."},
			{"speaker": "NARRATOR", "text": "7 new reels recommended. Check them out!"}
		]

func _on_intro_dialog_finished() -> void:
	alarm_off_button.visible = true
	alarm_off_button.pressed.connect(_on_alarm_off_pressed)

func _on_alarm_off_pressed() -> void:
	alarm.stop()
	alarm_off_button.hide()

	choice_popup.option_selected.connect(_on_morning_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices(_get_choice_options())

func _get_choice_options() -> Array[Dictionary]:
	if GameState.toxicity <= -3:
		return [
			{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Take the time to reply, put the phone down, get ready for work."},
			{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Reply 'morning', scroll for 15 minutes."},
			{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Scroll reels for as long as you can."}
		]
	elif GameState.toxicity <= 2:
		return [
			{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Take the time to reply, put the phone down, get ready for work."},
			{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Reply 'morning', scroll for 15 minutes."},
			{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Scroll reels for as long as you can."}
		]
	else:
		return [
			{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Text Ana, put the phone down, get ready for work."},
			{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Scroll for 15 minutes before getting up."},
			{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Scroll reels for as long as you can."}
		]

func _on_morning_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			if GameState.toxicity + 2 > 2:
				_show_result_dialog([
					{"speaker": "NARRATOR", "text": "You decide to text Ana first."},
					{"speaker": "NARRATOR", "text": "You put the phone down and got ready for work."},
					{"speaker": "NARRATOR", "text": "You didn't have a text to reply to, but at least you won't be late for work."}
				])
			else:
				_show_result_dialog([
					{"speaker": "NARRATOR", "text": "You take your time replying to the text, putting real effort and meaning behind your words."},
					{"speaker": "NARRATOR", "text": "You put the phone down and got ready for work."},
					{"speaker": "NARRATOR", "text": "You arrive early to work. Ana responds to your text."},
					{"speaker": "ANA", "text": "Have a good day at work <3"}
				])
		"B":
			GameState.modify_toxicity(1)
			if GameState.toxicity - 1 > 2:
				_show_result_dialog([
					{"speaker": "NARRATOR", "text": "You scroll for 15 minutes before getting up."},
					{"speaker": "NARRATOR", "text": "You're on autopilot. You head to work on time."}
				])
			else:
				_show_result_dialog([
					{"speaker": "NARRATOR", "text": "You reply with a simple 'morning'. You scroll for 15 minutes, then get up."},
					{"speaker": "NARRATOR", "text": "You're on autopilot. You head to work on time. Ana sees your text and likes it."}
				])
		"C":
			GameState.modify_toxicity(2)
			_start_slideshow()

func _start_slideshow() -> void:
	slides.clear()
	for i in range(1, 5):
		slides.append(load("res://Art/Slide Shows/Day2/%d.png" % i))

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
				{"speaker": "NARRATOR", "text": "You watch videos for 45 minutes. Alpha male content about the workplace, repackaged as professional advice."},
				{"speaker": "NARRATOR", "text": "You screenshot three of these videos."},
				{"speaker": "NARRATOR", "text": "Rushing out of bed you barely have the time to get dressed, you can't even think about grabbing breakfast!"},
				{"speaker": "NARRATOR", "text": "You're going to be late for work, hopefully the boss doesn't notice."}
		])
	else:
		slideshow_image.texture = slides[current_slide]

func _show_result_dialog(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_result_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_dialog_finished() -> void:
	SceneLoader.load_scene(next_scene)
