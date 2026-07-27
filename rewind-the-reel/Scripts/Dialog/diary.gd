extends Node2D

@onready var written_text: RichTextLabel = $UI/WrittenText

@export var typewriter_speed: float = 0.04

var full_text: String = ""
var tween: Tween
var is_typing: bool = false

func _ready() -> void:
	full_text = _get_diary_text()
	
	GlobalHome.is_marker_visible("Mirror", true)
	if full_text == "":
		written_text.text = ""
		await get_tree().create_timer(2.0).timeout
		_on_diary_finished()
		return

	written_text.visible_characters = 0
	written_text.text = full_text
	is_typing = true

	var char_count: int = full_text.length()
	var duration: float = char_count * typewriter_speed

	tween = create_tween()
	tween.tween_property(written_text, "visible_characters", char_count, duration)
	tween.tween_callback(func(): is_typing = false)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if is_typing:
			_skip_typewriter()
		else:
			_on_diary_finished()

func _skip_typewriter() -> void:
	if tween:
		tween.kill()
	written_text.visible_characters = -1
	is_typing = false

func _get_diary_text() -> String:
	match GameState.current_day:
		1:
			return _day1_entry()
		2:
			return _day2_entry()
		3:
			return _day3_entry()
		_:
			return "..."

func _day1_entry() -> String:
	if GameState.day_toxicity <= -3:
		return "It was a good day. Ana seemed really happy tonight. I liked spending time with her. The dinner was nice, we should do it more often. She mentioned applying for a job. I hope she gets it."
	elif GameState.day_toxicity <= 2:
		return "The day was okay. Ana got a little sensitive at one point but we moved past it. She's stressed about the job thing, probably. I should ask more about it."
	else:
		return "I felt kind of off all day. Like everything I said landed wrong somehow. Ana seemed weird towards the end. Not sure what I did. Maybe she's on her period."

func _day2_entry() -> String:
	if GameState.day_toxicity <= -3:
		return "It was a tough day, but I handled it right. I talked to the intern, he needed it. The office can sometimes be too much. I have to draw the line. I'm happy Ana is so supportive."
	elif GameState.day_toxicity <= 2:
		return "The intern's mistake was a mess, but it happens. I'm so tired. Ana is getting on my nerves a little."
	else:
		return "It was a long day. The intern made the whole team look bad, someone had to say something. The group chat got a bit too much, but I wasn't wrong about it. Don't know what Ana's problem is."

func _day3_entry() -> String:
	if GameState.day_toxicity <= -3:
		return "The gym was good. I saw a girl recording her workout, I wonder if she's a YouTuber or something. Ana called me. I'm glad she opened up to me."
	elif GameState.day_toxicity <= 2:
		return "The gym was fine. Ana called, something's off. We talked tonight. I hope we're okay. I've had a hard week."
	else:
		return "..."

func _on_diary_finished() -> void:
	match GameState.current_day:
		1:
			GameState.current_day = 2
			get_tree().change_scene_to_file("res://Scenes/Dialogs Day 2/morning_day2Dialog.tscn")
		2:
			GameState.current_day = 3
			get_tree().change_scene_to_file("res://Scenes/Dialogs Day 3/morning_day3Dialog.tscn")
		3:
			get_tree().change_scene_to_file("res://Scenes/Dialogs Day 3/ending.tscn")
