extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup

func _ready() -> void:
	dialog_box.dialog_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		"You stop in the morning for coffee.",
		"Your girlfriend is there with her two friends.",
		"She calls you to join. You sit down.",
		"Friend one is venting: \"My boss just takes credit for everything.\"",
		"Everyone looks at you since you just sat down."
	])

func _on_intro_finished() -> void:
	choice_popup.option_selected.connect(_on_first_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Yeah, that sounds awful. What happened?"},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Give a nod/shrug and check your phone briefly"},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "That's just how workplaces are. Get used to it."}
	])

func _on_first_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_result([
				"Friend 1 opens up. Your girlfriend squeezes your hand under the table.",
				"Friend 2 strongly agrees."
			])
		"B":
			GameState.modify_toxicity(1)
			_show_result([
				"Conversation moves on. Girlfriend notices but doesn't say anything.",
				"Friend 2 glares."
			])
		"C":
			GameState.modify_toxicity(2)
			_show_result([
				"Silence. All eyes on you.",
				"Friend 1 raises an eyebrow. Girlfriend looks at her coffee sadly.",
				"Friend 2 asks: \"What's wrong with you?\""
			])

func _show_result(lines: Array[String]) -> void:
	dialog_box.dialog_finished.connect(_on_result_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_finished() -> void:
	print("Sledeći deo cafe scene to be continued")
