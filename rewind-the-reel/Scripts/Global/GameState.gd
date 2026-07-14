extends Node

signal toxicity_changed(new_value: int)

var toxicity: int = 0

var current_day: int = 1

func modify_toxicity(amount: int) -> void:
	toxicity += amount
	toxicity_changed.emit(toxicity)
	print("Toxicity meter: ", toxicity)
