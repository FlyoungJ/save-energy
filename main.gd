extends Node2D

@export_range(1, 500, 1, "or_greater") var pixels_per_percent := 60.0
@export_range(0, 100, 1) var recharge_percent := 20.0
@export_range(64, 540, 1, "or_greater") var vision_radius := 192.0

var battery := 100.0
var playing := false
var appliances_left := 0


func _ready() -> void:
	$Player.set_physics_process(false)
	$HUD.hide()
	$Screen.show()
	$Screen/Start.pressed.connect(start_game)


func start_game() -> void:
	$Screen.hide()
	$HUD.show()
	$HUD/BatteryBar.value = battery

	# The light follows the player. The HUD is on a separate canvas.
	$Night.show()
	var light: PointLight2D = $Player/Vision
	light.texture_scale = 2.0 * vision_radius / light.texture.get_width()
	light.show()

	# Shuffle once, then remove each marker as it is used.
	var spawn_points := $ApplianceSpawns.get_children()
	spawn_points.shuffle()
	for appliance in get_tree().get_nodes_in_group("appliances"):
		var spawn_point: Marker2D = spawn_points.pop_back()
		appliance.global_position = spawn_point.global_position
		appliances_left += 1
		appliance.turned_off.connect(_on_appliance_turned_off)

	playing = true
	$Player.set_physics_process(true)


func _on_player_moved(distance: float) -> void:
	change_battery(-distance / pixels_per_percent)
	if is_zero_approx(battery):
		# Stop now, but let the physics engine report contact on the last step.
		$Player.set_physics_process(false)
		await get_tree().physics_frame
		await get_tree().physics_frame
		if not playing:
			return
		if is_zero_approx(battery) and appliances_left > 0:
			end_game(false)
		else:
			$Player.set_physics_process(true)


func _on_appliance_turned_off() -> void:
	if not playing:
		return

	appliances_left -= 1
	change_battery(recharge_percent)
	if appliances_left == 0:
		end_game(true)


func change_battery(amount: float) -> void:
	battery = clampf(battery + amount, 0.0, 100.0)
	$HUD/BatteryBar.value = battery


func end_game(won: bool) -> void:
	playing = false
	$Player.set_physics_process(false)
	$Player.velocity = Vector2.ZERO
	$HUD.hide()
	$Screen.show_result(won, roundi(battery))

	# Reload the scene to reset the player, battery and appliances for the menu.
	await get_tree().create_timer(3.0).timeout
	get_tree().reload_current_scene()
