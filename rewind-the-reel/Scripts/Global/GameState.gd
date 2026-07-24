extends Node

signal toxicity_changed(new_value: int)

var toxicity: int = 0
var day_toxicity: int = 0
var current_day: int = 1

func modify_toxicity(amount: int) -> void:
	toxicity += amount
	day_toxicity += amount
	toxicity_changed.emit(toxicity)
	print("Total toxicity: ", toxicity, " | Day toxicity: ", day_toxicity)

func reset_day_toxicity() -> void:
	day_toxicity = 0

func reset_game() -> void:
	toxicity = 0
	day_toxicity = 0
	current_day = 1
