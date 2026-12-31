extends Button
class_name ButtoneffectsModule2
@export var ease_type: Tween.EaseType
@export var trans_type: Tween.TransitionType
@export var anim_duration: float = 0.07
@export var scale_amount: Vector2 = Vector2(1.1,1.1)
@export var rotation_amount: float =3.0
@onready var button : Button = self

var tween: Tween

func _ready() -> void:
	button.mouse_entered.connect(on_mouse_hovered.bind(true))
	button.mouse_exited.connect(on_mouse_hovered.bind(false))
#	button.pivot_offset_ratio = Vector2(0.5, 0.5 )

func on_mouse_hovered(hovered: bool) -> void:
	reset_tween()
#	tween.tween_property(button, "scale",
#		 scale_amount if hovered else Vector2.ONE, anim_duration)
#	reset_tween()
#	tween.tween_property(button, "rotation_degrees",
#		 rotation_amount * [-1,1].pick_random() if hovered else 0.0, anim_duration)

func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(ease_type).set_trans(trans_type).set_parallel(true)
	
func _on_pressed():
	get_tree().change_scene_to_file("res://Scenes/home.tscn")
	
