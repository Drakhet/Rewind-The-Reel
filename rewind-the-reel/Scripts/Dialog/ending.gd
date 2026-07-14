extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox

func _ready() -> void:
	dialog_box.dialog_finished.connect(_on_ending_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_ending_lines())

func _get_ending_lines() -> Array[Dictionary]:
	if GameState.toxicity <= -4:
		return [
			{"speaker": "NARRATOR", "text": "In your pajamas, you look at the mirror."},
			{"speaker": "NARRATOR", "text": "Smiling. Content."},
			{"speaker": "NARRATOR", "text": "You had the chance to rewind the reel. You took it."}
		]
	elif GameState.toxicity <= 4:
		return [
			{"speaker": "NARRATOR", "text": "In your pajamas, you look at the mirror."},
			{"speaker": "NARRATOR", "text": "Disheveled. Scared."},
			{"speaker": "NARRATOR", "text": "You had the chance to rewind the reel. You almost took it."}
		]
	else:
		return [
			#Just dialog for now, if there is time it will be actual buttons and stuff
			{"speaker": "ANA", "text": "I've been trying to figure out how to say this for a while, so I'm just going to say it."},
			{"speaker": "ANA", "text": "This week felt like being with someone who had already decided I was the problem."},
			{"speaker": "ANA", "text": "I keep going over our conversations trying to find where I misread something. I don't think I did."},
			{"speaker": "ANA", "text": "I don't think you're a bad person. I think something got into your head this week and you let it stay there."},
			{"speaker": "ANA", "text": "I need some space. I don't know what comes after that yet."},
			{"speaker": "NARRATOR", "text": "The reply button is visible. You can't press it."},
			{"speaker": "NARRATOR", "text": "The user has blocked you and you can't reply."},
			{"speaker": "NARRATOR", "text": "In your normal clothes, you look at the mirror."},
			{"speaker": "NARRATOR", "text": "Terrified of yourself and what you became."},
			{"speaker": "NARRATOR", "text": "You had a chance to rewind the reel."}
		]

func _on_ending_finished() -> void:
	print("TO BE ADDED")
