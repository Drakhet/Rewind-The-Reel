extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var portrait: TextureRect = $Portrait
@onready var background: Sprite2D = $Background
@onready var yes_button: TextureButton = $UI/RewindPopup/YesButton
@onready var no_button: TextureButton = $UI/RewindPopup/NoButton
@onready var rewind_popup: Control = $UI/RewindPopup
@export var first_scene: StringName = &""
@export var next_scene: StringName = &""
func _ready() -> void:
	portrait.texture = load(_get_portrait_path())
	dialog_box.dialog_finished.connect(_on_ending_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_ending_lines())

func _get_portrait_path() -> String:
	if GameState.day_toxicity >= 4:
		return "res://Art/Character/MC Faces/MC ANGRY.png"
	elif GameState.day_toxicity >= 2:
		return "res://Art/Character/MC Faces/MC LITTLE ANGRY.png"
	else:
		return "res://Art/Character/MC Faces/MC NORMAL.png"

func _get_ending_lines() -> Array[Dictionary]:
	if GameState.toxicity <= -4:
		return [
			{"speaker": "NARRATOR", "text": "At your home, you look in the mirror."},
			{"speaker": "NARRATOR", "text": "Smiling. Content."},
			{"speaker": "NARRATOR", "text": "You had the chance to rewind the reel. You took it."}
		]
	elif GameState.toxicity <= 2:
		return [
			{"speaker": "NARRATOR", "text": "At your home, you look in the mirror."},
			{"speaker": "NARRATOR", "text": "Disheveled. Scared."},
			{"speaker": "NARRATOR", "text": "You had the chance to rewind the reel. You almost took it."}
		]
	else:
		return [
			{"speaker": "NARRATOR", "text": "Ana sent you a text."},
			{"speaker": "ANA", "text": "I've been trying to figure out how to say this for a while, so I'm just going to say it."},
			{"speaker": "ANA", "text": "This week felt like being with someone who had already decided I was the problem."},
			{"speaker": "ANA", "text": "I keep going over our conversations trying to find where I misread something. I don't think I did."},
			{"speaker": "ANA", "text": "I don't think you're a bad person. I think something got into your head this week and you let it stay there."},
			{"speaker": "ANA", "text": "I need some space. I don't know what comes after that yet."},
			{"speaker": "NARRATOR", "text": "The reply button is visible. You can't press it."},
			{"speaker": "NARRATOR", "text": "The user has blocked you and you can't reply."},
			{"speaker": "NARRATOR", "text": "You look at yourself in the mirror."},
			{"speaker": "NARRATOR", "text": "Terrified of yourself and what you became."},
			{"speaker": "NARRATOR", "text": "You had a chance to rewind the reel."}
		]

func _on_ending_finished() -> void:
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "Rewind the reel?"}
	])
	rewind_popup.visible = true
	yes_button.pressed.connect(_on_yes_pressed, CONNECT_ONE_SHOT)
	no_button.pressed.connect(_on_no_pressed, CONNECT_ONE_SHOT)

	
func _on_yes_pressed() -> void:
	rewind_popup.visible = false
	dialog_box.show_dialog([
	{"speaker": "NARRATOR", "text": "You took the chance to rewind and do better..."}
	])
	await get_tree().create_timer(1).timeout
	GameState.reset_game()
	SceneLoader.load_scene(first_scene)

func _on_no_pressed() -> void:
	rewind_popup.visible = false
	
	if GameState.toxicity >= 4:
		dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You gave up the chance to try again..."}
		])
	else:
		dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You already did the best you could..."}
		])
	await get_tree().create_timer(1).timeout
	SceneLoader.load_scene(next_scene)
