extends Control
class_name DialogBox

signal dialog_finished

@onready var dialog_text: RichTextLabel = $DialogText

var lines: Array[String] = []
var current_line: int = 0

func _ready() -> void:
	visible = false

func show_dialog(text_lines: Array[String]) -> void:
	lines = text_lines
	current_line = 0
	visible = true
	_display_current_line()

func _display_current_line() -> void:
	dialog_text.text = lines[current_line]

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
