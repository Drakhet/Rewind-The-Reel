extends Node

var speakers: Dictionary = {
	"NARRATOR": {
		"color": Color(0.85, 0.85, 0.85),
		"icon": null
	},
	"MARK": {
		"color": Color(0.4, 0.75, 1.0),
		"icon": "res://Art/Character/Icons/mc_icon.png"
	},
	"ANA": {
		"color": Color(1.0, 0.55, 0.7),
		"icon": "res://Art/Character/Icons/gf_icon.png"
	},
	"SARAH": {
		"color": Color(0.7, 0.9, 0.5),
		"icon": "res://Art/Character/Icons/sarah_icon.png"
	},
	"YELENA": {
		"color": Color(0.9, 0.7, 0.4),
		"icon": "res://Art/Character/Icons/yelena_icon.png"
	},
	"HARRY": {
	"color": Color(0.8, 0.6, 0.9),
	"icon": null
	},
	"BEN": {
	"color": Color(0.6, 0.8, 0.9),
	"icon": null
	},
	"KAREN": {
	"color": Color(0.9, 0.6, 0.6),
	"icon": null
	},
	"STEVE": {
	"color": Color(0.656, 0.7, 0.266, 1.0),
	"icon": "res://Art/Character/Icons/steve_icon.png"
	}
	
}

func get_color(speaker: String) -> Color:
	if speakers.has(speaker):
		return speakers[speaker]["color"]
	return Color.WHITE

func get_icon(speaker: String) -> Texture2D:
	if speakers.has(speaker) and speakers[speaker]["icon"] != null:
		return load(speakers[speaker]["icon"])
	return null
