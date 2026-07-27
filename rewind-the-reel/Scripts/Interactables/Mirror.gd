extends StaticBody2D
@export var next_scene: StringName = &""
@onready var quest_marker: QuestMarker = $QuestMarker
@onready var interactable: Area2D = $Interactable
@onready var mirror: StaticBody2D = $"."
@export var marker_id: String = "Mirror"

func _ready() -> void:
	var visible = GlobalHome.is_marker_visible(marker_id, true)
	quest_marker.visible = visible
	if visible:
		quest_marker._start_bobbing()
		interactable.interact_name = "[E]"
	else:
		interactable.interact_name = ""
	interactable.interact = _on_interact
	
func _on_interact():
	interactable.interact_name = ""
	quest_marker.tween.kill()
	GlobalHome.set_marker_visible(marker_id, false)
	interactable.is_interactable = false
	if quest_marker.visible == true:
		quest_marker.visible = false
		SceneLoader.load_scene(next_scene)
