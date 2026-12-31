extends CharacterBody2D

@export var speed := 240.0


func _physics_process(_delta: float) -> void:
	# Speed: one axis at a time.
	var direction := Vector2.ZERO
	direction.x = Input.get_axis("move_left", "move_right")
	if direction.x == 0:
		direction.y = Input.get_axis("move_up", "move_down")

	velocity = direction * speed
	move_and_slide()

	# Set robot inside the window.
	var half_size: Vector2 = $CollisionShape2D.shape.size / 2
	position = position.clamp(half_size, get_viewport_rect().size - half_size)
