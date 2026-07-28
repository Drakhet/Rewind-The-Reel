extends Control
@onready var options_panel: Panel = $OptionsPanel
@onready var panel_container: PanelContainer = $PanelContainer

func _ready():
	visible = false
	get_tree().paused = false
func resume():
	visible=false
	get_tree().paused = false
func pause():
	visible=true
	options_panel.visible=false
	print("Paused")
	get_tree().paused = true

func _unhandled_input(event):
	if event.is_action_pressed("pause"):
		if get_tree().paused:
			resume()
		else:
			pause()

func _on_resume_button_pressed() -> void:
	resume()


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_options_pressed() -> void:
	panel_container.visible=false
	options_panel.visible = true


func _on_back_pressed() -> void:
	panel_container.visible=true
	options_panel.visible = false
