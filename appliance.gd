extends Area2D

signal turned_off

var is_on := true


func _on_body_entered(body: Node2D) -> void:
	if is_on and body is CharacterBody2D:
		is_on = false
		$ColorRect.color = Color.WHITE
		turned_off.emit()
