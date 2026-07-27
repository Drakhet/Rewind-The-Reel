extends Button
class_name ChoiceOption
signal option_pressed(option_id: String)

@onready var letter_texture: TextureRect = $VBoxContainer/LetterTexture
@onready var description_label: Label = $VBoxContainer/DescriptionLabel
@onready var click_sound: AudioStreamPlayer = $ClickSound

@export var scale_amount: Vector2 = Vector2(1.15, 1.15)
@export var anim_duration: float = 0.15

var option_id: String = ""
var tween: Tween

func _ready() -> void:
	clip_contents = true
	letter_texture.pivot_offset = letter_texture.size / 2
	mouse_entered.connect(_on_hover.bind(true))
	mouse_exited.connect(_on_hover.bind(false))
	pressed.connect(_on_pressed)

func setup(id: String, texture_path: String, description: String) -> void:
	option_id = id
	letter_texture.texture = load(texture_path)
	letter_texture.custom_minimum_size = Vector2(60, 60)
	letter_texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	letter_texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	description_label.text = description
	description_label.custom_minimum_size = Vector2(90, 0)
	description_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	description_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	description_label.add_theme_color_override("font_color", Color(0.95, 0.93, 0.88))
	description_label.add_theme_color_override("font_outline_color", Color.BLACK)
	description_label.add_theme_constant_override("outline_size", 4)
	description_label.add_theme_font_size_override("font_size", 14)

func _on_hover(hovered: bool) -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(letter_texture, "scale", scale_amount if hovered else Vector2.ONE, anim_duration)

func _on_pressed() -> void:
	option_pressed.emit(option_id)
	click_sound.play()
