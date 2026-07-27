extends CharacterBody2D

@export var speed: float = 60.0

@onready var animated_sprite =$AnimatedSprite2D

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	move_and_slide()

	if speed == 0:
		direction.x = 0
		direction.y = 0
		
	if direction == Vector2.ZERO:
		animated_sprite.play("Idle")
		return

	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			animated_sprite.play("Walk_Right")
		else:
			animated_sprite.play("Walk_Left")
	else:
		if direction.y > 0:
			animated_sprite.play("Walk_Down")
		else:
			animated_sprite.play("Walk_Up")
