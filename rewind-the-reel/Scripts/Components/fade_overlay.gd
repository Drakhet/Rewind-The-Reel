extends CanvasLayer
class_name FadeOverlay

@onready var rect: ColorRect = $ColorRect

func _ready() -> void:
	rect.color = Color(0, 0, 0, 0)

func quick_fade(fade_duration: float = 0.15) -> void:
	var tween_out: Tween = create_tween()
	tween_out.tween_property(rect, "color:a", 1.0, fade_duration)
	await tween_out.finished

	var tween_in: Tween = create_tween()
	tween_in.tween_property(rect, "color:a", 0.0, fade_duration)
	await tween_in.finished
