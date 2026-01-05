extends Node3D

@onready var player_spawn: Marker3D = $Players/PlayerSpawn
@onready var ghost_spawn: Marker3D = $Ghosts/GhostSpawn
@onready var sanity_label: Label = $HUD/SanityLabel
@onready var evidence_label: Label = $HUD/EvidenceLabel
@onready var interaction_prompt: Label = $HUD/InteractionPrompt

var player_scene: PackedScene = preload("res://scenes/player.tscn")
var ghost_scene: PackedScene = preload("res://scenes/ghost.tscn")

var player: Node3D = null
var ghost: Node3D = null

func _ready() -> void:
	print("Game scene loaded")
	GameManager.game_started.connect(_on_game_started)
	GameManager.evidence_collected.connect(_on_evidence_collected)
	EventManager.event_triggered.connect(_on_event_triggered)
	
	setup_game()

func setup_game() -> void:
	if multiplayer.is_server():
		spawn_ghost()
	
	spawn_player()
	GameManager.start_game()

func spawn_player() -> void:
	var new_player = player_scene.instantiate()
	new_player.name = str(multiplayer.get_unique_id())
	new_player.position = player_spawn.position
	get_node("Players").add_child(new_player)
	
	new_player.set_multiplayer_authority(multiplayer.get_unique_id())
	player = new_player
	
	player.sanity_changed.connect(_on_sanity_changed)
	
	print("Player spawned at ", player_spawn.position)

func spawn_ghost() -> void:
	var ghost_types = ["Phantom", "Wraith", "Specter"]
	var selected_type = ghost_types[randi() % ghost_types.size()]
	
	var new_ghost = ghost_scene.instantiate()
	new_ghost.name = "Ghost"
	new_ghost.position = ghost_spawn.position
	new_ghost.ghost_type = selected_type
	get_node("Ghosts").add_child(new_ghost)
	
	new_ghost.add_to_group("ghosts")
	ghost = new_ghost
	
	GameManager.ghost_type = selected_type
	print("Ghost spawned: ", selected_type)

func _on_game_started() -> void:
	print("Game has started")

func _on_sanity_changed(value: float) -> void:
	sanity_label.text = "Sanity: " + str(int(value)) + "%"

func _on_evidence_collected(evidence_type: String) -> void:
	evidence_label.text = "Evidence: " + str(GameManager.get_evidence_count()) + "/6"
	print("Evidence collected: ", evidence_type)

func _on_event_triggered(event_name: String, data: Dictionary) -> void:
	print("Event triggered: ", event_name, " ", data)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if player:
			if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			else:
				Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
