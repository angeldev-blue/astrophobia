extends "res://scripts/equipment.gd"

@export var max_record_time: float = 30.0
@export var voice_sensitivity: float = 0.5

var is_recording: bool = false
var recording_timer: float = 0.0
var recorded_voices: Array = []
var last_voice_time: float = 0.0

func _ready() -> void:
	super._ready()
	equipment_name = "Voice Recorder"

func perform_action() -> void:
	if not is_recording:
		start_recording()
	else:
		stop_recording()

func start_recording() -> void:
	is_recording = true
	recording_timer = 0.0
	print("Voice Recorder started")

func stop_recording() -> void:
	is_recording = false
	print("Voice Recorder stopped - " + str(recorded_voices.size()) + " voices recorded")

func _process(delta: float) -> void:
	if not is_recording:
		return
	
	recording_timer += delta
	
	if recording_timer >= max_record_time:
		stop_recording()
		return
	
	listen_for_ghost_voice()

func listen_for_ghost_voice() -> void:
	var ghosts = get_tree().get_nodes_in_group("ghosts")
	
	for ghost in ghosts:
		var distance = global_position.distance_to(ghost.global_position)
		if distance <= 10.0 and ghost.current_state >= ghost.GhostState.HAUNTING:
			var is_voice_detected = check_for_voice(ghost)
			if is_voice_detected:
				var voice_time = Time.get_ticks_msec()
				if voice_time - last_voice_time > 2000:
					recorded_voices.append({
						"time": voice_time,
						"duration": randf() * 2.0 + 1.0
					})
					last_voice_time = voice_time
					print("Ghost voice detected!")
					
					if recorded_voices.size() >= 3:
						GameManager.add_evidence("Ghost Writing")
						GameManager.add_evidence("Spirit Box")

func check_for_voice(ghost: Node) -> bool:
	return randf() < voice_sensitivity * 0.01
