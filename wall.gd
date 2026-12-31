@tool
extends CollisionShape2D


func _ready() -> void:
	# Update the wall when its rectangle is resized in the editor.
	shape.changed.connect(queue_redraw)


func _draw() -> void:
	# Draw the wall directly over its collision box.
	var size: Vector2 = shape.size
	draw_rect(Rect2(-size / 2, size), Color.WHITE)
