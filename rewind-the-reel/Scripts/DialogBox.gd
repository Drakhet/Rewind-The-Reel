extends Control
class_name DialogBox

signal dialog_finished

@onready var dialog_text: RichTextLabel = $DialogText
@onready var speaker_icon: TextureRect = $SpeakerIcon

var lines: Array[Dictionary] = []
var current_line: int = 0

func _ready() -> void:
	visible = false

func show_dialog(dialogue_lines: Array[Dictionary]) -> void:
	lines = dialogue_lines
	current_line = 0
	visible = true
	_display_current_line()

func _display_current_line() -> void:
	var line: Dictionary = lines[current_line]
	var speaker: String = line.get("speaker", "NARRATOR")
	var text: String = line.get("text", "")

	dialog_text.text = text
	dialog_text.add_theme_color_override("default_color", SpeakerData.get_color(speaker))

	var icon: Texture2D = SpeakerData.get_icon(speaker)
	speaker_icon.visible = icon != null
	if icon:
		speaker_icon.texture = icon

func _input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_advance()

func _advance() -> void:
	current_line += 1
	if current_line >= lines.size():
		visible = false
		dialog_finished.emit()
	else:
		_display_current_line()
