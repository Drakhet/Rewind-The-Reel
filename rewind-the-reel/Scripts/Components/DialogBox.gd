extends Control
class_name DialogBox

signal dialog_finished

@onready var dialog_text: RichTextLabel = $DialogText
@onready var speaker_icon: TextureRect = $SpeakerIcon

@export var typewriter_speed: float = 0.02  

var lines: Array[Dictionary] = []
var current_line: int = 0
var is_typing: bool = false
var typewriter_tween: Tween

func _ready() -> void:
	visible = false
	dialog_text.visible_ratio = 1.0
	dialog_text.bbcode_enabled = true

func show_dialog(dialogue_lines: Array[Dictionary]) -> void:
	lines = dialogue_lines
	current_line = 0
	visible = true
	_display_current_line()

func _display_current_line() -> void:
	var line: Dictionary = lines[current_line]
	var speaker: String = line.get("speaker", "NARRATOR")
	var text: String = line.get("text", "")

	dialog_text.add_theme_color_override("default_color", SpeakerData.get_color(speaker))

	var icon: Texture2D = SpeakerData.get_icon(speaker)
	speaker_icon.visible = icon != null
	if icon:
		speaker_icon.texture = icon

	_start_typewriter(text)

func _start_typewriter(text: String) -> void:
	if typewriter_tween:
		typewriter_tween.kill()

	dialog_text.text = text
	dialog_text.visible_characters = 0
	is_typing = true

	var char_count: int = text.length()
	var duration: float = char_count * typewriter_speed

	typewriter_tween = create_tween()
	typewriter_tween.tween_property(dialog_text, "visible_characters", char_count, duration)
	typewriter_tween.tween_callback(func(): is_typing = false)

func _input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if is_typing:
			_skip_typewriter()
		else:
			_advance()

func _skip_typewriter() -> void:
	if typewriter_tween:
		typewriter_tween.kill()
	dialog_text.visible_characters = -1
	is_typing = false

func _advance() -> void:
	current_line += 1
	if current_line >= lines.size():
		visible = false
		dialog_finished.emit()
	else:
		_display_current_line()
