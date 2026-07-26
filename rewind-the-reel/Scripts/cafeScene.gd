extends Node2D

const HEALTHY_TRACK = preload("res://Audio/Music/cafe healthy.wav")
const TOXIC_TRACK = preload("res://Audio/Music/cafe toxic.wav")
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func _ready() -> void:
	DayManager.change_time_night()
	var choice: AudioStream
	if GameState.toxicity <= -2:
		choice=HEALTHY_TRACK
	else: choice = TOXIC_TRACK
		
	if audio_stream_player.stream != choice:
		audio_stream_player.stream = choice
		audio_stream_player.play()
