extends Node2D
@export var next_scene: StringName = &""
var counter
func _ready() -> void:
	await get_tree().create_timer(3.0).timeout
	
	SceneLoader.load_scene(next_scene)
