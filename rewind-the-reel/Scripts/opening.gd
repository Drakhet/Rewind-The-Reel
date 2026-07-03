extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var alarm_off_button: Button = $AlarmOffButton
@onready var choice_popup: Control = $UI/ChoicePopup
@onready var get_up_button: Button = $UI/ChoicePopup/HBoxContainer/GetUpButton
@onready var scroll_button: Button = $UI/ChoicePopup/HBoxContainer/ScrollButton
@onready var dialog_box: DialogBox = $UI/DialogBox

func _ready() -> void:
	choice_popup.visible = false
	alarm_off_button.visible = false

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished)
	dialog_box.show_dialog([
		"7:14 AM. The alarm goes off.",
		"The room is a mess — clothes on the floor, gym bag by the door, a half-read book on the nightstand.",
		"The phone is right there."
	])

	alarm.play()

	alarm_off_button.pressed.connect(_on_alarm_off_pressed)
	get_up_button.pressed.connect(_on_get_up_pressed)
	scroll_button.pressed.connect(_on_scroll_pressed)

func _on_intro_dialog_finished() -> void:
	alarm_off_button.visible = true

func _on_alarm_off_pressed() -> void:
	alarm.stop()
	alarm_off_button.hide()
	choice_popup.visible = true

func _on_get_up_pressed() -> void:
	print("Igrač je odabrao: ustani iz kreveta")

func _on_scroll_pressed() -> void:
	print("Igrač je odabrao: skroluj telefon")
