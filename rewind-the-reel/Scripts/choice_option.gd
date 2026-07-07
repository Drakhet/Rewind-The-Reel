extends VBoxContainer
class_name ChoiceOption

signal pressed(option_id: String)

@onready var button: TextureButton = $Button
@onready var description_label: Label = $DescriptionLabel

var option_id: String = ""

func setup(id: String, texture_path: String, description: String) -> void:
	option_id = id
	button.texture_normal = load(texture_path)
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.custom_minimum_size = Vector2(80, 80)
	description_label.text = description
	button.pressed.connect(_on_button_pressed)

func _on_button_pressed() -> void:
	pressed.emit(option_id)
