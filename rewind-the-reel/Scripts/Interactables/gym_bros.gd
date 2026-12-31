extends StaticBody2D
@export var marker_id: String = "GymBros"
@export var next_scene: StringName = &""
@onready var steve_display: CharacterDisplay = $SteveDisplay
@onready var david_display: CharacterDisplay = $DavidDisplay
@onready var quest_marker: QuestMarker = $QuestMarker
@onready var interactable: Area2D = $Interactable
@onready var jane_display: CharacterDisplay = $"../GymGirl/JaneDisplay"
@onready var interactable_2: Area2D = $"../GymGirl/Interactable2"
@onready var quest_marker_2: QuestMarker = $"../GymGirl/QuestMarker2"
@onready var choice_popup: ChoicePopup = $"../UI/ChoicePopup"
@onready var choice_button: ButtonEffectsTexture = $"../UI/ChoicePopup/ChoiceButton"
@onready var dialog_box: DialogBox = $"../UI/DialogBox"
@onready var pause: Control = $"../UI/Pause"
@onready var fade_overlay: FadeOverlay = $"../UI/FadeOverlay"
@onready var player: CharacterBody2D = $"../Player"


func _ready() -> void:
	interactable.is_interactable = true
	quest_marker.visible = true
	var visible = GlobalHome.is_marker_visible(marker_id, true)
	quest_marker.visible = visible
	if visible:
		quest_marker._start_bobbing()
	interactable.interact = _on_interact

	
func _on_interact():
	if  not interactable.is_interactable:
		return
	interactable.is_interactable = false
	interactable.interact_name = ""
	player.speed = 0
	
	quest_marker.tween.kill()
	GlobalHome.set_marker_visible(marker_id, false)
	GlobalHome.marker_count+=1
	steve_display.setup("STEVE", "normal")
	david_display.setup("DAVID", "normal")

	if quest_marker.visible == true:
		quest_marker.visible = false
		dialog_box.dialog_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)
		dialog_box.show_dialog([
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
			steve_display.set_expression("smirk")
			await fade_overlay.quick_fade()
			_show_talk_result([
				{"speaker": "NARRATOR", "text": "Johan grins. Fist bump."},
				{"speaker": "NARRATOR", "text": "You join in, badmouthing Ana."}
			])
	player.speed = 60
	collision_layer = 4
	if GlobalHome.marker_count == 2:
		player.speed = 0
		dialog_box.dialog_finished.connect(_on_call_dialog_finished, CONNECT_ONE_SHOT)
		dialog_box.show_dialog([
			{"speaker": "NARRATOR", "text": "You're done for the day. You're about to head home when..."},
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
				{"speaker": "NARRATOR", "text": "The mood shifts. Ana sounds better."},
				{"speaker": "NARRATOR", "text": "You finally head home."}
			])
		"B":
			GameState.modify_toxicity(-1)
			await fade_overlay.quick_fade()
			_show_call_result([
				{"speaker": "ANA", "text": "Okay. Talk to you tomorrow."},
				{"speaker": "NARRATOR", "text": "You finally head home."}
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
				{"speaker": "NARRATOR", "text": "She hangs up."},
				{"speaker": "NARRATOR", "text": "You finally head home."}
			])


func _show_talk_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_talk_result_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)


func _show_call_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_scene_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_talk_result_finished() -> void:
	steve_display.visible = false
	david_display.visible = false

func _on_scene_finished() -> void:
	if GlobalHome.marker_count == 2:
		SceneLoader.load_scene(next_scene)
