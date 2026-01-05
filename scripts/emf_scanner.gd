extends "res://scripts/equipment.gd"

@export_range(0, 5) var emf_sensitivity: float = 2.0
@export var max_emf_range: float = 10.0

var current_emf_level: int = 0
var emf_readings: Array = []
var is_scanning: bool = false
var scan_timer: float = 0.0
var scan_interval: float = 0.5

func _ready() -> void:
	super._ready()
	equipment_name = "EMF Scanner"

func perform_action() -> void:
	is_scanning = not is_scanning
	if is_scanning:
		print("EMF Scanner activated")
	else:
		print("EMF Scanner deactivated")

func _process(delta: float) -> void:
	if not is_scanning:
		return
	
	scan_timer += delta
	if scan_timer >= scan_interval:
		scan_timer = 0.0
		scan_for_ghost()

func scan_for_ghost() -> void:
	var ghosts = get_tree().get_nodes_in_group("ghosts")
	
	for ghost in ghosts:
		var distance = global_position.distance_to(ghost.global_position)
		if distance <= max_emf_range:
			var emf_strength = calculate_emf_strength(distance, ghost)
			current_emf_level = emf_strength
			
			if emf_strength >= emf_sensitivity:
				print("EMF Level ", emf_strength, " detected!")
				show_emf_reading(emf_strength)
				
				if emf_strength == 5:
					GameManager.add_evidence("EMF Level 5")

func calculate_emf_strength(distance: float, ghost: Node) -> int:
	var strength = int((1.0 - (distance / max_emf_range)) * 5.0 * ghost.aggression)
	return clamp(strength, 1, 5)

func show_emf_reading(level: int) -> void:
	var display_text = "EMF: " + str(level)
	print(display_text)
