extends Node2D

@export_range(1, 500, 1, "or_greater") var pixels_per_percent := 60.0
@export_range(0, 100, 1) var recharge_percent := 20.0

var battery := 100.0


func _ready() -> void:
	$HUD/BatteryBar.value = battery

	# Choose one of the eight markers when the scene starts.
	var spawn_point: Marker2D = $ApplianceSpawns.get_children().pick_random()
	$Appliance.global_position = spawn_point.global_position


func _on_player_moved(distance: float) -> void:
	change_battery(-distance / pixels_per_percent)


func _on_appliance_turned_off() -> void:
	change_battery(recharge_percent)


func change_battery(amount: float) -> void:
	battery = clampf(battery + amount, 0.0, 100.0)
	$HUD/BatteryBar.value = battery
