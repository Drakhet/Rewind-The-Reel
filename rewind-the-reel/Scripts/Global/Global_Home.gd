extends Node2D

var marker_State: Dictionary = {}
var marker_count: int = 0
func set_marker_visible(id: String, is_visible: bool) -> void:
	marker_State[id] = is_visible
var player_positionx: int = 41
var player_positiony: int = -45

func is_marker_visible(id: String, default_state: bool = true) -> bool:
	return marker_State.get(id, default_state)
