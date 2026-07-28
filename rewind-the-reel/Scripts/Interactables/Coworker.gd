extends StaticBody2D
@export var marker_id: String = "Coworker"
@export var next_scene: StringName = &"" 
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var intern_display: CharacterDisplay = $InternDisplay
@onready var interactable: Area2D = $Interactable
@onready var quest_marker: QuestMarker = $QuestMarker
@onready var ui: CanvasLayer = $"../UI"
@onready var choice_popup: ChoicePopup = $"../UI/ChoicePopup"
@onready var choice_button: ButtonEffectsTexture = $"../UI/ChoicePopup/ChoiceButton"
@onready var dialog_box: DialogBox = $"../UI/DialogBox"
@onready var pause: Control = $"../UI/Pause"
@onready var fade_overlay: FadeOverlay = $"../UI/FadeOverlay"
@onready var player: CharacterBody2D = $"../Player"

var intern_choice_was_toxic: bool = false

func _ready() -> void:
	intern_display.setup("INTERN", "sad")
	GlobalHome.set_marker_visible("Mirror", true)
	var visible = GlobalHome.is_marker_visible(marker_id, true)
	quest_marker.visible = true
	if visible:
		quest_marker._start_bobbing()
	interactable.interact = _on_interact
	
func _on_interact():
	interactable.interact_name = ""
	player.speed = 0
	quest_marker.tween.kill()
	GlobalHome.set_marker_visible(marker_id, false)
	if quest_marker.visible == true:
		quest_marker.visible = false
		dialog_box.dialog_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)
		dialog_box.show_dialog([
			{"speaker": "NARRATOR", "text": "You walk past him."}
		])

func _on_intro_finished() -> void:
	choice_popup.option_selected.connect(_on_intern_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "Give him friendly advice. Encourage and reassure him."},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Nod at him and walk past."},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "\"You're useless. A mistake like this should get you fired!\""}
	])

func _on_intern_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			intern_choice_was_toxic = false
			intern_display.set_expression("smile")
			await fade_overlay.quick_fade()
			_show_intern_result([
				{"speaker": "MARK", "text": "Everyone makes mistakes. I sent the wrong proposal to the client when I first started working here. You'll be fine."},
				{"speaker": "NARRATOR", "text": "The intern smiles for the first time. You talk. You laugh."}
			])
		"B":
			GameState.modify_toxicity(-1)
			intern_choice_was_toxic = false
			await fade_overlay.quick_fade()
			_show_intern_result([
				{"speaker": "NARRATOR", "text": "The intern sits alone. He gets through the day by himself."},
				{"speaker": "NARRATOR", "text": "You notice he has a disappointed look on his face."}
			])
		"C":
			GameState.modify_toxicity(2)
			intern_choice_was_toxic = true
			intern_display.set_expression("sad")
			await fade_overlay.quick_fade()
			_show_intern_result([
				{"speaker": "NARRATOR", "text": "Walking past him later you notice his eyes are red from crying."},
				{"speaker": "NARRATOR", "text": "He isn't making eye contact with anyone and is barely able to do any work."},
				{"speaker": "NARRATOR", "text": "He was already down. Now it's worse."}
			])

func _show_intern_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_intern_result_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_intern_result_finished() -> void:
	dialog_box.dialog_finished.connect(_on_chat_intro_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "You go back to your desk."},
		{"speaker": "NARRATOR", "text": "The company group chat is exploding."},
		{"speaker": "HARRY", "text": "Honestly, this whole situation today is embarrassing. A whole month and ur still not checking ur work."},
		{"speaker": "BEN", "text": "ngl, I had to redo two of his documents."},
		{"speaker": "KAREN", "text": "And the public correction email, damn."}
	])

func _on_chat_intro_finished() -> void:
	choice_popup.option_selected.connect(_on_chat_choice_made, CONNECT_ONE_SHOT)
	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": "\"He's in this chat. He made a mistake, he knows it. Leave him alone.\""},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "Read it. Don't reply."},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "\"How hard is it to do your own work, on a scale from intern to ten?\""}
	])

func _on_chat_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			GameState.modify_toxicity(-2)
			await fade_overlay.quick_fade()
			_show_chat_result([
				{"speaker": "NARRATOR", "text": "The chat goes quiet."}
			])
		"B":
			GameState.modify_toxicity(1)
			await fade_overlay.quick_fade()
			_show_chat_result([
				{"speaker": "NARRATOR", "text": "The chat continues to explode. You're not part of it, but you're not outside of it either."}
			])
		"C":
			GameState.modify_toxicity(2)
			intern_choice_was_toxic = true
			await fade_overlay.quick_fade()
			_show_chat_result([
				{"speaker": "NARRATOR", "text": "The chat reacts. Laughing emojis. Agreement."},
				{"speaker": "NARRATOR", "text": "You became part of something that tore a person down."}
			])

func _show_chat_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_chat_result_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)

func _on_chat_result_finished() -> void:
	dialog_box.dialog_finished.connect(_on_end_of_day_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog([
		{"speaker": "NARRATOR", "text": "The day is over. You're packing up."},
		{"speaker": "NARRATOR", "text": "Just before heading out you get a text from Ana."},
		{"speaker": "ANA", "text": "How was your day?"}
	])

func _on_end_of_day_finished() -> void:
	choice_popup.option_selected.connect(_on_final_choice_made, CONNECT_ONE_SHOT)

	var option_a_text: String
	if intern_choice_was_toxic:
		option_a_text = "Talk about your day. Tell her how you put the intern in his place."
	else:
		option_a_text = "Talk about your day. About helping the intern."

	choice_popup.show_choices([
		{"id": "A", "texture_path": "res://Art/Letters/A.png", "description": option_a_text},
		{"id": "B", "texture_path": "res://Art/Letters/B.png", "description": "\"It was an okay day.\""},
		{"id": "C", "texture_path": "res://Art/Letters/C.png", "description": "Badmouth the intern and tell her how amazing you are at the job"}
	])

func _on_final_choice_made(option_id: String) -> void:
	match option_id:
		"A":
			if intern_choice_was_toxic:
				GameState.modify_toxicity(1)
				await fade_overlay.quick_fade()
				_show_final_result([
					{"speaker": "NARRATOR", "text": "You tell her what you said to the intern, expecting her to agree."},
					{"speaker": "ANA", "text": "Wait, you said that to him? Why would you do something like that?"},
					{"speaker": "NARRATOR", "text": "You don't bother replying and go home for the day."}
				])
			else:
				GameState.modify_toxicity(-2)
				await fade_overlay.quick_fade()
				_show_final_result([
					{"speaker": "ANA", "text": "You are so amazing, babe. I'm proud of you. Get home safe!"},
					{"speaker": "NARRATOR", "text": "You tell her how you miss her and then you head home for the day."},

				])
		"B":
			GameState.modify_toxicity(-1)
			await fade_overlay.quick_fade()
			_show_final_result([
				{"speaker": "ANA", "text": "Okay, good."},
				{"speaker": "ANA", "text": "You go home for the day."}
			])
		"C":
			GameState.modify_toxicity(2)
			await fade_overlay.quick_fade()
			_show_final_result([
				{"speaker": "ANA", "text": "What is wrong with you?"},
				{"speaker": "NARRATOR", "text": "You don't bother replying and go home for the day."}

			])

func _show_final_result(lines: Array[Dictionary]) -> void:
	dialog_box.dialog_finished.connect(_on_scene_finished, CONNECT_ONE_SHOT)
	dialog_box.show_dialog(lines)
	player.speed = 60

func _on_scene_finished() -> void:
	SceneLoader.load_scene(next_scene)
