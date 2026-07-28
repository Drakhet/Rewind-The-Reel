extends Node2D

const HEALTHY_TRACK = preload("res://Audio/Music/cafe healthy.wav")
const TOXIC_TRACK = preload("res://Audio/Music/cafe toxic.wav")
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var fade_overlay: FadeOverlay = $Chair/UI/FadeOverlay
@onready var choice_popup: ChoicePopup = $Chair/UI/ChoicePopup
@onready var choice_button: ButtonEffectsTexture = $Chair/UI/ChoicePopup/ChoiceButton
@onready var dialog_box: DialogBox = $Chair/UI/DialogBox
@onready var pause: Control = $Chair/UI/Pause
@onready var player: CharacterBody2D = $Player

func _ready() -> void:
	player.speed = 0
	DayManager.change_time_night()
	var choice: AudioStream
	if GameState.toxicity <= 1:
		choice=HEALTHY_TRACK
	else: choice = TOXIC_TRACK
		
	if audio_stream_player.stream != choice:
		audio_stream_player.stream = choice
		audio_stream_player.play()
	dialog_box.show_dialog([
	{"speaker": "NARRATOR", "text": "You stop for coffee in the morning"},
	{"speaker": "NARRATOR", "text": "Ana is there with her two friends. She calls you over to join."}
	])
	player.speed = 60
	
