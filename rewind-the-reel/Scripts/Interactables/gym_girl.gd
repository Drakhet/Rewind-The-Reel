extends StaticBody2D
@export var marker_id: String = "GymBros"
@export var next_scene: StringName = &"" 
@onready var jane_display: CharacterDisplay = $JaneDisplay
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var interactable_2: Area2D = $Interactable2
@onready var quest_marker_2: QuestMarker = $QuestMarker2
@onready var choice_popup: ChoicePopup = $"../UI/ChoicePopup"
@onready var choice_button: ButtonEffectsTexture = $"../UI/ChoicePopup/ChoiceButton"
@onready var dialog_box: DialogBox = $"../UI/DialogBox"
@onready var pause: Control = $"../UI/Pause"
@onready var fade_overlay: FadeOverlay = $"../UI/FadeOverlay"
@onready var player: CharacterBody2D = $"../Player"


func _ready() -> void:
	quest_marker_2.visible = true
	var visible = GlobalHome.is_marker_visible(marker_id, true)
	quest_marker_2.visible = visible
	if visible:
		quest_marker_2._start_bobbing()
	interactable_2.interact = _on_interact
	
func _on_interact():
	if  not interactable_2.is_interactable:
		return
	interactable_2.is_interactable = false
	interactable_2.interact_name = ""
	player.speed = 0
	quest_marker_2.tween.kill()
	GlobalHome.set_marker_visible(marker_id, false)
	GlobalHome.marker_count+= 1
	
	if quest_marker_2.visible == true:
		quest_marker_2.visible = false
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
			await fade_overlay.quick_fade()
			_show_girl_result([
				{"speaker": "NARRATOR", "text": "She looks at you appalled. She gets uncomfortable and leaves."}
			])

func _show_girl_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_call_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)


func _on_call_intro_finished() -> void:
	jane_display.visible = false
	player.speed = 60
	collision_layer = 4
	if GlobalHome.marker_count == 2:
		player.speed = 0
		dialog_box.dialog_finished.connect(_on_call_dialog_finished, CONNECT_ONE_SHOT)
		dialog_box.show_dialog([
			{"speaker": "NARRATOR", "text": "You're done for the day. You prepare to head home."},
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

func _show_call_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_scene_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_scene_finished() -> void:
	if GlobalHome.marker_count == 2:
		SceneLoader.load_scene(next_scene)
