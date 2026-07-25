extends Area2D
@export var next_scene: StringName = &""
@onready var interact_panel = $"../../InteractPanel"
var player_inside: bool = false
func _ready():
	interact_panel.visible = false

func _on_body_entered(body: Node2D) -> void:
		print("Something entered Area2D: ", body.name)
		player_inside = true
		interact_panel.visible = true


func _on_body_exited(body: Node2D) -> void:
	print("Something exited Area2D: ", body.name)
	if body.is_in_group("player"):
		player_inside = false
		interact_panel.visible = false

func interact_input(event_: InputEvent) -> void:
	if player_inside and event_.is_action_pressed("Interact"):
		SceneLoader.load_scene(next_scene)
