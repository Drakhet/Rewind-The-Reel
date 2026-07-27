extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var fade_overlay: FadeOverlay = $UI/FadeOverlay
@onready var steve_display: CharacterDisplay = $GymBros/SteveDisplay
@onready var david_display: CharacterDisplay = $GymBros/DavidDisplay
@onready var jane_display: CharacterDisplay = $GymGirl/JaneDisplay
@export var next_scene: StringName = &""

const HEALTHY_TRACK = preload("res://Audio/Music/gym main loop.wav")
const TOXIC_TRACK = preload("res://Audio/Music/gym toxic.wav")

func _ready() -> void:
	GlobalHome.set_marker_visible("Mirror", true)
	GlobalHome.marker_count = 0
	var choice: AudioStream
	if GameState.toxicity <= -2:
		choice = HEALTHY_TRACK
	else:
		choice = TOXIC_TRACK

	if audio_stream_player.stream != choice:
		audio_stream_player.stream = choice
		audio_stream_player.play()
	dialog_box.show_dialog([
	{"speaker": "NARRATOR", "text": "You're at the gym, doing an exercise on a machine."},
	{"speaker": "NARRATOR", "text": "Two guys are talking next to you."}
	])
	
