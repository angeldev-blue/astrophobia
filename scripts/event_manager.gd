extends Node

signal event_triggered(event_name: String, data: Dictionary)
signal ghost_event(event_type: String, location: Vector3)

var event_history: Array = []

func _ready() -> void:
	print("EventManager initialized")

func trigger_event(event_name: String, data: Dictionary = {}) -> void:
	event_history.append({
		"name": event_name,
		"data": data,
		"time": Time.get_unix_time_from_system()
	})
	event_triggered.emit(event_name, data)
	print("Event triggered: ", event_name)

func trigger_ghost_event(event_type: String, location: Vector3, data: Dictionary = {}) -> void:
	trigger_event("ghost_event", {
		"type": event_type,
		"location": location,
		"data": data
	})
	ghost_event.emit(event_type, location)

func get_recent_events(count: int = 10) -> Array:
	var start = max(0, event_history.size() - count)
	return event_history.slice(start)
