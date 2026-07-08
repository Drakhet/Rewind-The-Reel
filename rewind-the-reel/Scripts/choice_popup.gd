extends Control
class_name ChoicePopup

signal option_selected(option_id: String)

@onready var container: HBoxContainer = $HBoxContainer

var option_scene: PackedScene = preload("res://Scenes/Components/ChoiceOption.tscn")

func _ready() -> void:
	visible = false

func show_choices(options: Array[Dictionary]) -> void:
	for child in container.get_children():
		child.queue_free()

	for option in options:
		var opt: ChoiceOption = option_scene.instantiate()
		container.add_child(opt)
		opt.call_deferred("setup", option["id"], option["texture_path"], option["description"])
		opt.option_pressed.connect(_on_option_pressed)

	visible = true

func _on_option_pressed(option_id: String) -> void:
	visible = false
	option_selected.emit(option_id)
