extends Area2D
@export var next_scene: StringName = &""
@onready var player: CharacterBody2D = $"../Player"
func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(player):
	if player.is_in_group("player"):
		GlobalHome.player_positionx = 41
		GlobalHome.player_positiony = -45
		SceneLoader.load_scene(next_scene)
