extends Node2D
@export var next_scene: StringName = &""
@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var portrait: TextureRect = $Portrait
@onready var background: Sprite2D = $Background


func _ready() -> void:
	portrait.texture = load(_get_portrait_path())

	dialog_box.dialog_finished.connect(_on_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(_get_mirror_lines())

func _get_portrait_path() -> String:
	if GameState.toxicity >= 6:
		return "res://Art/Character/MC Faces/MC ANGRY.png"
	elif GameState.toxicity >= 4:
		return "res://Art/Character/MC Faces/MC LITTLE ANGRY.png"
	elif GameState.toxicity >= 2:
		return "res://Art/Character/MC Faces/MC NORMAL.png"
	else:
		return "res://Art/Character/MC Faces/MC SMILING.png"



func _get_mirror_lines() -> Array[Dictionary]:
	if GameState.toxicity >= 6:
		return [
			{"speaker": "NARRATOR", "text": "You get up. You get dressed."},
			{"speaker": "NARRATOR", "text": "The mirror catches your reflection."},
			{"speaker": "NARRATOR", "text": "There's anger in your eyes that you didn't see before."}
		]
	elif GameState.toxicity >= 4:
		return[
			{"speaker": "NARRATOR", "text": "You get up. You get dressed."},
			{"speaker": "NARRATOR", "text": "The mirror catches your reflection."},
			{"speaker": "NARRATOR", "text" : "There is a slight annoyance in your eyes."}
		]
	elif GameState.toxicity >= 2:
		return [
			{"speaker": "NARRATOR", "text": "You get up. You get dressed."},
			{"speaker": "NARRATOR", "text": "The mirror catches your reflection for a second."},
			{"speaker": "NARRATOR", "text": "."},
			{"speaker": "NARRATOR", "text": ".."},
			{"speaker": "NARRATOR", "text": "..."},
			{"speaker": "NARRATOR", "text": "You feel indifferent."}

		]
	else:
		return [
			{"speaker": "NARRATOR", "text": "You get up. You get dressed."},
			{"speaker": "NARRATOR", "text": "The mirror catches your reflection for a second."},
			{"speaker": "NARRATOR", "text": "You feel good about yourself, today is going to be a good day."}
		]

func _on_finished() -> void:
	SceneLoader.load_scene(next_scene)
