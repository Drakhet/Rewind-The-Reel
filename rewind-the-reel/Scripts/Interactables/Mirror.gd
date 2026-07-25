extends StaticBody2D
@export var next_scene: StringName = &""
@onready var mirror: StaticBody2D = $"."
@onready var interactable: Area2D = $Interactable

func _ready() -> void:
	interactable.interact = _on_interact
	
func _on_interact():
	interactable.is_interactable = false
	SceneLoader.load_scene(next_scene)
