extends Node2D


func _ready() -> void:
	# Choose one of the eight markers when the scene starts.
	var spawn_point: Marker2D = $ApplianceSpawns.get_children().pick_random()
	$Appliance.global_position = spawn_point.global_position
