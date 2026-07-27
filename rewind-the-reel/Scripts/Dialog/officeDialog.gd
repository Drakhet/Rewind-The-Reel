extends Node2D

@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var fade_overlay: FadeOverlay = $UI/FadeOverlay
@onready var intern_display: CharacterDisplay = $StaticBody2D/InternDisplay
@export var next_scene: StringName = &""

const HEALTHY_TRACK = preload("res://Audio/Music/office main loop.wav")
const TOXIC_TRACK = preload("res://Audio/Music/office toxic.wav")


func _ready() -> void:
	DayManager.change_time_night()
	var choice: AudioStream
	if GameState.toxicity <= -2:
		choice = HEALTHY_TRACK
	else:
		choice = TOXIC_TRACK

	if audio_stream_player.stream != choice:
		audio_stream_player.stream = choice
		audio_stream_player.play()

	intern_display.setup("INTERN", "sad")
	dialog_box.show_dialog([
	{"speaker": "NARRATOR", "text": "The new intern made a mistake and no one had caught it."},
	{"speaker": "NARRATOR", "text": "Now the client is angry. Everyone saw the correction email."},
	{"speaker": "NARRATOR", "text": "The intern is at his desk, staring at the screen, teary eyed."}
	])

	
