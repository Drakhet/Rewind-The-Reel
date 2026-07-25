extends Node

var characters: Dictionary = {
	"GF": {
		"normal": "res://Art/Character/GF Faces/GF NORMAL.png",
		"smile": "res://Art/Character/GF Faces/GF HAPPY.png",
		"sad": "res://Art/Character/GF Faces/GF CRYING.png",
		"angry": "res://Art/Character/GF Faces/GF ANGRY.png"
	},
	"MC": {
		"normal": "res://Art/Character/MC Faces/MC NORMAL.png",
		"smile": "res://Art/Character/MC Faces/MC SMILING.png",
		"angry": "res://Art/Character/MC Faces/MC LITTLE ANGRY.png",
		"very angry": "res://Art/Character/MC Faces/MC ANGRY.png",
		"smirk": "res://Art/Character/MC Faces/MC SMIRK.png"
	},
	"INTERN": {
		"normal": "res://Art/Character/INTERN Faces/INTERN NORMAL.png",
		"smile": "res://Art/Character/INTERN Faces/INTERN HAPPY.png",
		"sad": "res://Art/Character/INTERN Faces/INTERN SAD.png"
	},
	"JANE":{
		"normal": "res://Art/Character/Jane Faces/JANE NEUTRAL.png",
		"angry": "res://Art/Character/Jane Faces/JANE ANGRY.png"
	},
	"STEVE":{
		"normal": "res://Art/Character/Steve Faces/STEVE NORMAL.png",
		"embarassed": "res://Art/Character/Steve Faces/STEVE EMBARASSED.png",
		"smirk": "res://Art/Character/Steve Faces/STEVE SMIRK.png",
		"surprised": "res://Art/Character/Steve Faces/STEVE SURPRISED.png"
	},
	"DAVID":{
		"normal": "res://Art/Character/David Faces/DAVID NEUTRAL.png",
		"embarassed": "res://Art/Character/David Faces/DAVID EMBARASSED.png",
		"smirk": "res://Art/Character/David Faces/DAVID SMIRK.png",
		"surprised": "res://Art/Character/David Faces/DAVID SURPRISED.png"
	}
}

func get_expression_path(character: String, expression: String) -> String:
	if characters.has(character) and characters[character].has(expression):
		return characters[character][expression]
	elif characters.has(character):
		return characters[character].get("normal", "")
	return ""
