extends Node2D

@onready var alarm: AudioStreamPlayer2D = $AlarmClock
@onready var phone: Area2D = $Phone
@onready var collision_shape_2d: CollisionShape2D = $Phone/CollisionShape2D
@onready var label: Label = $Phone/CollisionShape2D/Label

func _ready() -> void:
	alarm.play()
	phone.input_event.connect(_on_phone_input)
	phone.input_pickable = true

func _on_phone_input(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_on_phone_clicked()

func _on_phone_clicked() -> void:
	print("Telefon kliknut") 
	alarm.stop()
	collision_shape_2d.disabled=true
	collision_shape_2d.visible=false
