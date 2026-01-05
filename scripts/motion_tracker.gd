extends "res://scripts/equipment.gd"

@export var detection_range: float = 20.0
@export var max_detections: int = 3

var detected_motions: Array = []
var last_detection_time: float = 0.0
var is_active: bool = false

func _ready() -> void:
	super._ready()
	equipment_name = "Motion Tracker"

func perform_action() -> void:
	is_active = not is_active
	if is_active:
		print("Motion Tracker activated")
	else:
		print("Motion Tracker deactivated")
		detected_motions.clear()

func _process(delta: float) -> void:
	if not is_active:
		return
	
	scan_for_motion()

func scan_for_motion() -> void:
	var ghosts = get_tree().get_nodes_in_group("ghosts")
	var new_detections = []
	
	for ghost in ghosts:
		var distance = global_position.distance_to(ghost.global_position)
		
		if distance <= detection_range:
			var direction = global_position.direction_to(ghost.global_position)
			var bearing = calculate_bearing(direction)
			
			var detection = {
				"distance": int(distance),
				"bearing": int(bearing),
				"time": Time.get_ticks_msec()
			}
			
			var is_new_detection = true
			for existing in detected_motions:
				if abs(existing["distance"] - detection["distance"]) < 2.0:
					is_new_detection = false
					break
			
			if is_new_detection:
				new_detections.append(detection)
	
	for detection in new_detections:
		if detected_motions.size() < max_detections:
			detected_motions.append(detection)
			display_detection(detection)

func calculate_bearing(direction: Vector3) -> float:
	var angle = atan2(direction.x, direction.z)
	var bearing = rad_to_deg(angle)
	if bearing < 0:
		bearing += 360
	return bearing

func display_detection(detection: Dictionary) -> void:
	var display_text = "Motion: " + str(detection["distance"]) + "m at " + str(detection["bearing"]) + "°"
	print(display_text)
