extends Panel
@onready var map_day: Sprite2D = $MapDay
@onready var map_night: Sprite2D = $MapNight
@onready var girlfriends_house_button: Button = $Girlfriends_House
@onready var home_button: Button = $Home
@onready var cafe_button: Button = $Cafe
@onready var work_button: Button = $Work
@onready var gym_button: Button = $Gym
@onready var fade_overlay: FadeOverlay = $UI/FadeOverlay
@onready var choice_popup: ChoicePopup = $UI/ChoicePopup
@onready var choice_button: ButtonEffectsTexture = $UI/ChoicePopup/ChoiceButton
@onready var dialog_box: DialogBox = $UI/DialogBox
@onready var pause: Control = $UI/Pause




@export var Girlfriend_House: StringName = &""
@export var Home: StringName = &""
@export var Cafe: StringName = &""
@export var Work: StringName = &""
@export var Gym: StringName = &""

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

const DAY_TRACK = preload("res://Audio/Music/map day.wav")
const NIGHT_TRACK = preload("res://Audio/Music/map night.wav")


func _ready() -> void:	
	var time = DayManager.current_time
	var day = DayManager.current_day
	
	
	var choice: AudioStream
	if time == 0:
		choice = DAY_TRACK
	else:
		choice = NIGHT_TRACK

	if audio_stream_player.stream != choice:
		audio_stream_player.stream = choice
		audio_stream_player.play()

	# Ovde je za testiranje da se menja vreme
	#DayManager.change_time_x() # x = day,night
	#DayManager.change_day_x() # x = 1,2,3

	
	if day == 1:
		if time == 0:
			home_button.disabled = true
			map_day.visible = true
			map_night.visible = false
			cafe_button.disabled = false
			girlfriends_house_button.disabled = true
			work_button.disabled = true
			gym_button.disabled = true
		else:
			dialog_box.show_dialog([
			{"speaker": "NARRATOR", "text": "You get a text message. It's Ana."},
			{"speaker": "ANA", "text": "Don't forget, Dinner at my place."}])
			home_button.disabled = true
			map_day.visible = false
			map_night.visible = true
			cafe_button.disabled = true
			work_button.disabled = true
			gym_button.disabled = true
			girlfriends_house_button.disabled = false
	if day == 2:
		if time == 0:
			home_button.disabled = true
			map_day.visible = true
			map_night.visible = false
			girlfriends_house_button.disabled = true
			cafe_button.disabled = true
			work_button.disabled = false
			gym_button.disabled = true
		else:
			home_button.disabled = false
			map_day.visible = false
			map_night.visible = true
			cafe_button.disabled = true
			work_button.disabled = true
			gym_button.disabled = true
			girlfriends_house_button.disabled = true
	if day == 3:
		if time == 0:
			home_button.disabled = true
			map_day.visible = true
			map_night.visible = false
			girlfriends_house_button.disabled = true
			cafe_button.disabled = true
			work_button.disabled = true
			gym_button.disabled = false
		else:
			home_button.disabled = false
			map_day.visible = false
			map_night.visible = true
			cafe_button.disabled = true
			work_button.disabled = true
			gym_button.disabled = true
			girlfriends_house_button.disabled = true




func _on_girlfriends_house_pressed() -> void:
	SceneLoader.load_scene(Girlfriend_House)


func _on_home_pressed() -> void:
	#DODATI NESTO TIPA I FORGOT TO DO SOMETHING AT HOME
	SceneLoader.load_scene(Home)


func _on_cafe_pressed() -> void:
	SceneLoader.load_scene(Cafe)


func _on_work_pressed() -> void:
	SceneLoader.load_scene(Work)


func _on_gym_pressed() -> void:
	SceneLoader.load_scene(Gym)
