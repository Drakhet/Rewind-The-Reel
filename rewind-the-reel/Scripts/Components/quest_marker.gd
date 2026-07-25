extends Node2D
class_name QuestMarker

@onready var icon: Sprite2D = $Icon

@export var bob_height: float = 8.0
@export var bob_duration: float = 0.6

var tween: Tween

func _ready() -> void:
	_start_bobbing()

func _start_bobbing() -> void:
	tween = create_tween().set_loops()
	tween.tween_property(icon, "position:y", -bob_height, bob_duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(icon, "position:y", 0.0, bob_duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func hide_marker() -> void:
	tween.kill()
	visible = false
