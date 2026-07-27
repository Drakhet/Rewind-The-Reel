extends Node2D

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var fade_overlay: FadeOverlay = $Objects/Onions/UI/FadeOverlay
@onready var choice_popup: ChoicePopup = $Objects/Onions/UI/ChoicePopup
@onready var choice_button: ButtonEffectsTexture = $Objects/Onions/UI/ChoicePopup/ChoiceButton
@onready var dialog_box: DialogBox = $Objects/Onions/UI/DialogBox
@export var next_scene: StringName = &""

const HEALTHY_TRACK = preload("res://Audio/Music/gf apartment.wav")
const TOXIC_TRACK = preload("res://Audio/Music/gf apartment toxic.wav")

func _ready() -> void:
	DayManager.change_day2()
	DayManager.change_time_day()
	GlobalHome.set_marker_visible("Mirror", true)
	var choice: AudioStream
	if GameState.toxicity <= -2:
		choice = HEALTHY_TRACK
	else:
		choice = TOXIC_TRACK

	if audio_stream_player.stream != choice:
		audio_stream_player.stream = choice
		audio_stream_player.play()
	
