extends CharacterBody3D

signal ghost_state_changed(new_state: String)
signal evidence_detected(evidence_type: String)

enum GhostState {
	IDLE,
	HUNTING,
	HAUNTING,
	ROAMING,
	INTERACTING
}

@export var ghost_name: String = "Unknown Entity"
@export var ghost_type: String = "Phantom"
@export var max_speed: float = 3.0
@export var hunt_speed: float = 8.0
@export var aggression: float = 0.5

var current_state: GhostState = GhostState.ROAMING
var target_player: Node3D = null
var roaming_points: Array = []
var current_roam_index: int = 0

var activity_level: float = 0.0
var player_proximity: float = 0.0

@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D
@onready var ghost_model: Node3D = $GhostModel
@onready var vision_area: Area3D = $VisionArea
@onready var vision_col: CollisionShape3D = $VisionArea/VisionCollision

func _ready() -> void:
	print("Ghost initialized: ", ghost_name, " (", ghost_type, ")")
	setup_ghost_type()
	set_process(true)

func _physics_process(delta: float) -> void:
	match current_state:
		GhostState.ROAMING:
			roam()
		GhostState.HUNTING:
			hunt(delta)
		GhostState.HAUNTING:
			haunt()
		GhostState.INTERACTING:
			interact_with_object()
	
	update_activity(delta)

func setup_ghost_type() -> void:
	match ghost_type:
		"Phantom":
			aggression = 0.3
			max_speed = 2.5
		"Wraith":
			aggression = 0.7
			max_speed = 4.0
		"Specter":
			aggression = 0.5
			max_speed = 3.0

func update_activity(delta: float) -> void:
	player_proximity = get_closest_player_distance()
	activity_level = lerp(activity_level, player_proximity * aggression, delta * 0.5)
	
	if activity_level > 0.8 and current_state != GhostState.HUNTING:
		change_state(GhostState.HUNTING)

func roam() -> void:
	if roaming_points.is_empty():
		return
	
	if navigation_agent.is_navigation_finished():
		current_roam_index = (current_roam_index + 1) % roaming_points.size()
		navigation_agent.set_target_position(roaming_points[current_roam_index])
	
	move_to_target(max_speed)

func hunt(delta: float) -> void:
	if not target_player:
		find_closest_player()
		return
	
	navigation_agent.set_target_position(target_player.global_position)
	move_to_target(hunt_speed)
	
	var distance_to_player = global_position.distance_to(target_player.global_position)
	if distance_to_player < 2.0:
		attack_player()

func haunt() -> void:
	trigger_random_event()

func interact_with_object() -> void:
	pass

func move_to_target(speed: float) -> void:
	if navigation_agent.is_navigation_finished():
		return
	
	var next_position = navigation_agent.get_next_path_position()
	var direction = (next_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()

func find_closest_player() -> void:
	var players = get_tree().get_nodes_in_group("players")
	var closest_dist = INF
	var closest_player = null
	
	for player in players:
		var dist = global_position.distance_to(player.global_position)
		if dist < closest_dist:
			closest_dist = dist
			closest_player = player
	
	target_player = closest_player

func get_closest_player_distance() -> float:
	var players = get_tree().get_nodes_in_group("players")
	var closest_dist = INF
	
	for player in players:
		var dist = global_position.distance_to(player.global_position)
		if dist < closest_dist:
			closest_dist = dist
	
	return 1.0 / (closest_dist + 1.0)

func trigger_random_event() -> void:
	var events = ["flicker_lights", "move_object", "emit_sound", "show_manifestation"]
	var selected_event = events[randi() % events.size()]
	
	match selected_event:
		"flicker_lights":
			EventManager.trigger_ghost_event("flicker_lights", global_position)
		"move_object":
			EventManager.trigger_ghost_event("move_object", global_position)
		"emit_sound":
			EventManager.trigger_ghost_event("emit_sound", global_position)
		"show_manifestation":
			EventManager.trigger_ghost_event("show_manifestation", global_position)

func attack_player() -> void:
	if target_player:
		EventManager.trigger_event("player_attacked", {"player_id": target_player.get_instance_id()})

func change_state(new_state: GhostState) -> void:
	current_state = new_state
	ghost_state_changed.emit(GhostState.keys()[new_state])
