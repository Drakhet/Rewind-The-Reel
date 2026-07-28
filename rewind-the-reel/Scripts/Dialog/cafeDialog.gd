extends Area2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var fade_overlay: FadeOverlay = $UI/FadeOverlay
@export var next_scene: StringName = "&"
@export var marker_id: String = "Chair"
@onready var player: CharacterBody2D = $"../Player"
@onready var sara: TileMapLayer = $"../Background_Tiles/Table/Sara"
@onready var yelena: TileMapLayer = $"../Background_Tiles/Table/Chair_Left/Yelena"
@onready var quest_marker: QuestMarker = $QuestMarker
@onready var interactable: Area2D = $Interactable

func _ready():
	player.speed = 60
	interactable.is_interactable = true
	DayManager.change_time_night()
	var visible = GlobalHome.is_marker_visible(marker_id, true)
	quest_marker.visible = true
	if visible:
		quest_marker._start_bobbing()
	interactable.interact = _on_interact
	
func _on_interact():
	player.speed = 0
	player.position.x = 72
	player.position.y = -27
	quest_marker.tween.kill()
	GlobalHome.set_marker_visible(marker_id, false)
	interactable.is_interactable = false
	
	if quest_marker.visible == true:
		quest_marker.visible = false
		dialog_box.dialog_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)
		dialog_box.show_dialog([
		{"speaker": "ANA", "text": "Hey, you finally made it."},
		{"speaker": "NARRATOR", "text": "They're mid conversation about something that happened at Sarah's job."},
		{"speaker": "SARAH", "text": "My boss always takes credit for everything I do. It's so exhausting."},
		{"speaker": "SARAH", "text": "I put three weeks of work into that report and now he's presenting like he wrote it."},
		{"speaker": "YELENA", "text": "Seriously, that's messed up. He has no shame!"},
		{"speaker": "ANA", "text": "What do you think Mark?"}
	])

func _on_intro_finished() -> void:
	choice_popup.option_selected.connect(_on_first_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Support Sarah."},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Give her a nod and check your phone briefly."},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Tell Sarah she is overreacting."}
	])

func _on_first_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			_show_result([
				{"speaker": "MARK", "text": "That's just awful, some bosses are so entitled."},
				{"speaker": "NARRATOR", "text": "Sarah opens up a bit more. Ana squeezes your hand under the table."},
				{"speaker": "NARRATOR", "text": "Yelena strongly agrees."}
			])
		"B":
			GameState.modify_toxicity(1)
			_show_result([
				{"speaker": "NARRATOR", "text": "The conversation moves on. Ana notices but doesn't say anything."},
				{"speaker": "NARRATOR", "text": "Yelena glares at you."}
			])
		"C":
			GameState.modify_toxicity(2)
			_show_result([
				{"speaker": "MARK", "text": "He's your boss, are you seriously complaining about him taking credit?"},
				{"speaker": "NARRATOR", "text": "The Table is filled with silence. All eyes are on you..."},
				{"speaker": "NARRATOR", "text": "Sarah raises an eyebrow. Ana looks at her coffee sadly.."},
				{"speaker": "NARRATOR", "text": "She can't even look you in the eyes."},
				{"speaker": "YELENA", "text": "What the hell is your problem?"}
			])

func _show_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_result_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_result_finished() -> void:
	await fade_overlay.quick_fade()
	_hide_friends()

	dialog_box.dialog_finished.connect(_on_walkout_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_walkout_lines())

func _hide_friends() -> void:
	yelena.visible = false
	sara.visible = false

func _get_walkout_lines() -> Array[Dictionary]:
	if GameState.day_toxicity <= -2:
		return [
			{"speaker": "NARRATOR", "text": "Ana's friends leave, laughing and waving goodbye."},
			{"speaker": "ANA", "text": "I'm really glad you came this morning. I know it's been a stressful period for you how have you been?"}
		]
	elif GameState.day_toxicity <= 1:
		return [
			{"speaker": "NARRATOR", "text": "After some time Ana's friends leave."},
			{"speaker": "ANA", "text": "You seem a bit off, Are you feeling okay?"}
		]
	else:
		return [
			{"speaker": "NARRATOR", "text": "Ana's friends storm out, Sarah looks defeated while Yelena is disappointed."},
			{"speaker": "ANA", "text": "Why would you say something like that?"},
			{"speaker": "ANA", "text": "What's going on, talk to me."},
		]

func _on_walkout_dialog_finished() -> void:
	choice_popup.option_selected.connect(_on_second_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Be honest and tell her you're having a hard time."},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "\"I'm fine, just a little tired.\""},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Tell her how you find her friends' complaints boring."}
	])

func _on_second_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			await fade_overlay.quick_fade()
			_show_final_result([
				{"speaker": "MARK", "text": "I'm feeling stressed these days. I've got a lot on my plate"},
				{"speaker": "ANA", "text": "Thank you for opening up, If you need to talk i'm always here."}
			])
		"B":
			GameState.modify_toxicity(0)
			await fade_overlay.quick_fade()
			_show_final_result([
				{"speaker": "NARRATOR", "text": "Ana accepts it."},
				{"speaker": "ANA", "text": "Get some rest. We'll see eachother tonight."},
				{"speaker": "NARRATOR", "text": "A moment passes. Maybe you should have asked her how she feels..."}
			])
		"C":
			GameState.modify_toxicity(2)
			await fade_overlay.quick_fade()
			_show_final_result([
				{"speaker": "ANA", "text": "Wow.. Okay..."},
				{"speaker": "NARRATOR", "text": "She leaves disappointed. Her words loom over you for a while..."}
			])

func _show_final_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_cafe_scene_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_cafe_scene_finished() -> void:
	SceneLoader.load_scene(next_scene)
