extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var alarm_off_button: Button = $AlarmOffButton
@onready var choice_popup: Control = $UI/ChoicePopup
@onready var healthy_button: Button = $UI/ChoicePopup/HBoxContainer/HealthyReplyButton
@onready var neutral_button: Button = $UI/ChoicePopup/HBoxContainer/NeutralScrollButton
@onready var toxic_button: Button = $UI/ChoicePopup/HBoxContainer/ToxicScrollButton
@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var toxicity_indicator: ColorRect = $UI/ToxicityIndicator

func _ready() -> void:
	choice_popup.visible = false
	alarm_off_button.visible = false

	GameState.toxicity_changed.connect(_on_toxicity_changed)

	dialog_box.dialog_finished.connect(_on_intro_dialog_finished)
	dialog_box.show_dialog([
		"7:14 AM. The alarm goes off.",
		"The room is a mess — clothes on the floor, gym bag by the door, a half-read book on the nightstand.",
		"The phone is right there."
	])

	alarm.play()

	alarm_off_button.pressed.connect(_on_alarm_off_pressed)
	healthy_button.pressed.connect(_on_healthy_pressed)
	neutral_button.pressed.connect(_on_neutral_pressed)
	toxic_button.pressed.connect(_on_toxic_pressed)

func _on_intro_dialog_finished() -> void:
	alarm_off_button.visible = true

func _on_alarm_off_pressed() -> void:
	alarm.stop()
	alarm_off_button.hide()
	choice_popup.visible = true

func _on_toxicity_changed(new_value: int) -> void:
	if new_value <= -2:
		toxicity_indicator.color = Color.GREEN
	elif new_value >= 2:
		toxicity_indicator.color = Color.RED
	else:
		toxicity_indicator.color = Color.YELLOW

# --- OPTION A: HEALTHY ---
func _on_healthy_pressed() -> void:
	choice_popup.visible = false
	GameState.modify_toxicity(-2)
	dialog_box.dialog_finished.connect(_on_healthy_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		"Mark replies to the text, not just a good morning, but real meaningfull words.",
		"Day starts quietly, but Mark is full of energy"
	])

func _on_healthy_dialog_finished() -> void:
	print("Nastavlja se healthy putanja...")
	go_to_map()
	
# --- OPTION B: NEUTRAL ---
func _on_neutral_pressed() -> void:
	choice_popup.visible = false
	GameState.modify_toxicity(1)
	dialog_box.dialog_finished.connect(_on_neutral_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		"Mark checks the message, likes it, and scrolls for a short while.",
		"Five minutes pass. He is now ready to get up"
	])

func _on_neutral_dialog_finished() -> void:
	print("Nastavlja se neutral putanja...")
	go_to_map()
# --- OPTION C: TOXIC ---
func _on_toxic_pressed() -> void:
	choice_popup.visible = false
	GameState.modify_toxicity(2)
	dialog_box.dialog_finished.connect(_on_toxic_dialog_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		"Mark scrolls. An hour passes without him noticing.",
		"Videos about confidence. About not being available. About being the prize.",
		"\"High value men don't arrange their life for anyone.\"",
		"The girlfriend's text sits there, unanswered.",
		"A follow-up arrives: \"Hello?\""
	])

func _on_toxic_dialog_finished() -> void:
	print("Nastavlja se toxic putanja: pokreni video slideshow ovde")
	go_to_map()
	
func go_to_map() -> void:
	#Vrednost moze da se promeni na bazi toxicity ako bude potrebe
	get_tree().change_scene_to_file("res://Scenes/home.tscn")
