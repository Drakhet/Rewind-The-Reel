extends TextureRect
class_name CharacterDisplay

var character_name: String = ""

func setup(character: String, expression: String = "normal") -> void:
	character_name = character
	set_expression(expression)

func set_expression(expression: String) -> void:
	var path: String = CharacterData.get_expression_path(character_name, expression)
	if path != "":
		texture = load(path)
