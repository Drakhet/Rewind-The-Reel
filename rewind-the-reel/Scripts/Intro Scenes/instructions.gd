extends Node2D

@export var next_scene: StringName = &""
var counter

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Continue"):
		SceneLoader.load_scene(next_scene);
