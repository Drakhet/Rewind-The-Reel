extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var fade_overlay: FadeOverlay = $UI/FadeOverlay
@onready var steve_display: CharacterDisplay = $SteveDisplay
@onready var david_display: CharacterDisplay = $DavidDisplay
@onready var jane_display: CharacterDisplay = $JaneDisplay
@onready var mark_display: TextureRect = $MarkDisplay
@export var next_scene: StringName = &""

const HEALTHY_TRACK = preload("res://Audio/Music/gym main loop maybe.wav")
const TOXIC_TRACK = preload("res://Audio/Music/gym main loop maybe.wav")

func _ready() -> void:
	var choice: AudioStream
	if GameState.toxicity <= -2:
		choice = HEALTHY_TRACK
	else:
		choice = TOXIC_TRACK

	if audio_stream_player.stream != choice:
		audio_stream_player.stream = choice
		audio_stream_player.play()

	mark_display.setup("MC", "normal")
	steve_display.setup("STEVE", "normal")
	david_display.setup("DAVID", "normal")
	jane_display.visible = false

	dialog_box.dialog_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You're at the gym, doing an exercise on a machine."},
		{"speaker": "NARRATOR", "text": "Two guys are talking next to you."},
		{"speaker": "STEVE", "text": "She cries about everything, man. I have to manage every word."},
		{"speaker": "STEVE", "text": "It's exhausting. I'm always the bad guy."},
		{"speaker": "STEVE", "text": "It's not my job to do the dishes. I'm not a woman."}
	])

func _on_intro_finished() -> void:
	choice_popup.option_selected.connect(_on_gym_talk_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Sorry for jumping in, but did you try talking to her? Do you eat the food off those dishes?"},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Give them a look, but don't say anything."},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Mine's crazy too. Say one honest thing and suddenly you're the problem."}
	])

func _on_gym_talk_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			david_display.set_expression("smirk")
			steve_display.set_expression("embarassed")
			await fade_overlay.quick_fade()
			_show_talk_result([
				{"speaker": "NARRATOR", "text": "David shrugs. Johan looks embarrassed and leaves."}
			])
		"B":
			GameState.modify_toxicity(1)
			await fade_overlay.quick_fade()
			_show_talk_result([
				{"speaker": "NARRATOR", "text": "They keep talking. The conversation gets worse."}
			])
		"C":
			GameState.modify_toxicity(2)
			mark_display.set_expression("smirk")
			steve_display.set_expression("smirk")
			await fade_overlay.quick_fade()
			_show_talk_result([
				{"speaker": "NARRATOR", "text": "Johan grins. Fist bump."},
				{"speaker": "NARRATOR", "text": "You join in, badmouthing Ana."}
			])

func _show_talk_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_talk_result_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_talk_result_finished() -> void:
	steve_display.visible = false
	david_display.visible = false
	mark_display.set_expression("normal")
	jane_display.visible = true
	jane_display.setup("JANE", "normal")

	dialog_box.dialog_finished.connect(_on_girl_scene_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "A girl in the gym is filming her workout."},
		{"speaker": "NARRATOR", "text": "You notice."}
	])

func _on_girl_scene_finished() -> void:
	choice_popup.option_selected.connect(_on_girl_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Ignore her. Keep working out."},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Stare at her."},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Walk into frame on purpose."}
	])

func _on_girl_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			await fade_overlay.quick_fade()
			_show_girl_result([
				{"speaker": "NARRATOR", "text": "Nothing happens. The girl smiles, looking at her phone."}
			])
		"B":
			GameState.modify_toxicity(1)
			jane_display.set_expression("angry")
			await fade_overlay.quick_fade()
			_show_girl_result([
				{"speaker": "NARRATOR", "text": "She turns the camera towards you. You walk away quickly."}
			])
		"C":
			GameState.modify_toxicity(2)
			jane_display.set_expression("angry")
			mark_display.set_expression("angry")
			await fade_overlay.quick_fade()
			_show_girl_result([
				{"speaker": "NARRATOR", "text": "She looks at you appalled. She gets uncomfortable and leaves."}
			])

func _show_girl_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_call_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_call_intro_finished() -> void:
	jane_display.visible = false
	mark_display.set_expression("normal")

	dialog_box.dialog_finished.connect(_on_call_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You're done for the day. You go home."},
		{"speaker": "NARRATOR", "text": "Ana calls."},
		{"speaker": "ANA", "text": "Can we talk? I think something has been off for a few days and I just want to talk to you."}
	])

func _on_call_dialog_finished() -> void:
	choice_popup.option_selected.connect(_on_call_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "\"You're not imagining it. It's been a tiring week. I want to talk about it.\""},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "\"I hear you. I've had a rough week. I need to think.\""},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "\"Honestly, you've been off too. I don't know what you want from me.\""}
	])

func _on_call_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			await fade_overlay.quick_fade()
			_show_call_result([
				{"speaker": "NARRATOR", "text": "The mood shifts. Ana sounds better."}
			])
		"B":
			GameState.modify_toxicity(-1)
			await fade_overlay.quick_fade()
			_show_call_result([
				{"speaker": "ANA", "text": "Okay. Talk to you tomorrow."}
			])
		"C":
			GameState.modify_toxicity(2)
			await fade_overlay.quick_fade()
			_show_call_result([
				{"speaker": "NARRATOR", "text": "There is a pause"},
				{"speaker": "NARRATOR", "text": "."},
				{"speaker": "NARRATOR", "text": ".."},
				{"speaker": "NARRATOR", "text": "..."},
				{"speaker": "ANA", "text": "Okay."},
				{"speaker": "NARRATOR", "text": "She hangs up."}
			])

func _show_call_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_scene_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_scene_finished() -> void:
	SceneLoader.load_scene(next_scene)
