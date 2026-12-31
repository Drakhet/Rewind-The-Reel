extends Control
@onready var exit: ButtoneffectsModule3 = $Exit
@export var play_button: Button
@export var initial_scene: StringName = &""
@onready var options: ButtoneffectsModule2 = $Options
@onready var options_panel: Panel = $OptionsPanel
@onready var title_panel: TextureRect = $TextureRect
@onready var color_panel: ColorRect = $ColorRect

func _ready():
	$AudioStreamPlayer.play()
	play_button.pressed.connect(_on_button_pressed)
	options_panel.visible = false


func _on_button_pressed() -> void:
	SceneLoader.load_scene(initial_scene)



func _on_options_pressed() -> void:
	play_button.visible = false
	options.visible = false
	title_panel.visible = false
	exit.visible = false
	options_panel.visible = true
	color_panel.visible = false

func _on_back_pressed() -> void:
	options_panel.visible = false
	play_button.visible = true
	options.visible = true
	title_panel.visible = true
	exit.visible = true
	color_panel.visible = true
