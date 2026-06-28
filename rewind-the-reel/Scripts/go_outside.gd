extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(player):
	get_tree().change_scene_to_file("res://Scenes/outside.tscn")
