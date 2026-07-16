extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox

func _ready() -> void:
	dialog_box.dialog_finished.connect(_on_diary_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_diary_lines())

func _get_diary_lines() -> Array[Dictionary]:
	match GameState.current_day:
		1:
			return _day1_entry()
		2:
			return _day2_entry()
		3:
			return _day3_entry()
		_:
			return [{"speaker": "DIARY", "text": "..."}]

func _day1_entry() -> Array[Dictionary]:
	if GameState.day_toxicity <= -3:
		return [
			{"speaker": "DIARY", "text": "It was a good day. Ana seemed really happy tonight."},
			{"speaker": "DIARY", "text": "I liked spending time with her. The dinner was nice, we should do it more often."},
			{"speaker": "DIARY", "text": "She mentioned applying for a job. I hope she gets it."}
		]
	elif GameState.day_toxicity <= 2:
		return [
			{"speaker": "DIARY", "text": "The day was okay. Ana got a little sensitive at one point but we moved past it."},
			{"speaker": "DIARY", "text": "She's stressed about the job thing, probably. I should ask more about it."}
		]
	else:
		return [
			{"speaker": "DIARY", "text": "I felt kind of off all day. Like everything I said landed wrong somehow."},
			{"speaker": "DIARY", "text": "Ana seemed weird towards the end. Not sure what I did."},
			{"speaker": "DIARY", "text": "Maybe she's on her period."}
		]

func _day2_entry() -> Array[Dictionary]:
	if GameState.day_toxicity <= -3:
		return [
			{"speaker": "DIARY", "text": "It was a tough day, but I handled it right."},
			{"speaker": "DIARY", "text": "I talked to the intern, he needed it. The office can sometimes be too much."},
			{"speaker": "DIARY", "text": "I have to draw the line. I'm happy Ana is so supportive."}
		]
	elif GameState.day_toxicity <= 2:
		return [
			{"speaker": "DIARY", "text": "The intern's mistake was a mess, but it happens. I'm so tired."},
			{"speaker": "DIARY", "text": "Ana is getting on my nerves a little."}
		]
	else:
		return [
			{"speaker": "DIARY", "text": "It was a long day. The intern made the whole team look bad, someone had to say something."},
			{"speaker": "DIARY", "text": "The group chat got a bit too much, but I wasn't wrong about it."},
			{"speaker": "DIARY", "text": "Don't know what Ana's problem is."}
		]

func _day3_entry() -> Array[Dictionary]:
	if GameState.day_toxicity <= -3:
		return [
			{"speaker": "DIARY", "text": "The gym was good. I saw a girl recording her workout, I wonder if she's a YouTuber or something."},
			{"speaker": "DIARY", "text": "Ana called me. I'm glad she opened up to me."}
		]
	elif GameState.day_toxicity <= 2:
		return [
			{"speaker": "DIARY", "text": "The gym was fine. Ana called, something's off."},
			{"speaker": "DIARY", "text": "We talked tonight. I hope we're okay. I've had a hard week."}
		]
	else:
		return []  # HIGH = nema unosa, samo prazna stranica

func _on_diary_finished() -> void:
	match GameState.current_day:
		1:
			GameState.current_day = 2
			get_tree().change_scene_to_file("res://Scenes/Dialogs Day 2/morning_day2Dialog.tscn")
		2:
			GameState.current_day = 3
			get_tree().change_scene_to_file("res://Scenes/Dialogs Day 3/morning_day3Dialog.tscn")
		3:
			get_tree().change_scene_to_file("res://Scenes/ending.tscn")
