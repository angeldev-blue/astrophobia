extends "res://scripts/equipment.gd"

@export var detection_range: float = 15.0
@export var detection_angle: float = 60.0
@export var thermal_sensitivity: float = 1.0

var target_temp: float = 20.0
var is_active: bool = false
var current_direction: Vector3 = Vector3.FORWARD

func _ready() -> void:
	super._ready()
	equipment_name = "Thermal Imager"

func perform_action() -> void:
	is_active = not is_active
	if is_active:
		print("Thermal Imager activated")
	else:
		print("Thermal Imager deactivated")
		target_temp = 20.0

func _process(delta: float) -> void:
	if not is_active:
		return
	
	scan_for_temperature()

func scan_for_temperature() -> void:
	var ghosts = get_tree().get_nodes_in_group("ghosts")
	var found_cold_spot = false
	
	for ghost in ghosts:
		var ghost_direction = (ghost.global_position - global_position).normalized()
		var angle_to_ghost = global_position.direction_to(ghost.global_position).angle_to(current_direction)
		
		var distance = global_position.distance_to(ghost.global_position)
		
		if distance <= detection_range and angle_to_ghost <= deg_to_rad(detection_angle):
			target_temp = -10.0 * thermal_sensitivity
			found_cold_spot = true
			break
	
	if not found_cold_spot:
		target_temp = lerp(target_temp, 20.0, 0.1)
	
	display_temperature(target_temp)
	
	if target_temp <= -10.0 * thermal_sensitivity:
		GameManager.add_evidence("Freezing Temperatures")

func display_temperature(temp: float) -> void:
	var temp_text = "Temp: " + str(int(temp)) + "°C"
	print(temp_text)
