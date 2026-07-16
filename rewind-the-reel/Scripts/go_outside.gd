extends Area2D
@export var next_scene: StringName = &""
func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(player):
	SceneLoader.load_scene(next_scene)
