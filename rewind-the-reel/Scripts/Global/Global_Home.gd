extends Node2D

var marker_State: Dictionary = {}

func set_marker_visible(id: String, is_visible: bool) -> void:
	marker_State[id] = is_visible

func is_marker_visible(id: String, default_state: bool = true) -> bool:
	return marker_State.get(id, default_state)
