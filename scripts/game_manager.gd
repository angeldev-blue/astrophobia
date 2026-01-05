extends Node

signal game_started()
signal game_ended(reason: String)
signal round_started()
signal round_ended(reason: String)
signal evidence_collected(evidence_type: String)
signal ghost_identified(ghost_type: String)

enum GameState {
	MENU,
	LOBBY,
	INVESTIGATING,
	GAME_OVER
}

var current_state: GameState = GameState.MENU
var is_host: bool = false
var max_players: int = 4
var current_players: int = 0
var difficulty: float = 1.0

var round_timer: float = 0.0
var evidence_found: Array = []
var ghost_type: String = ""

func _ready() -> void:
	print("GameManager initialized")

func start_game() -> void:
	current_state = GameState.INVESTIGATING
	game_started.emit()
	print("Game started")

func end_game(reason: String) -> void:
	current_state = GameState.GAME_OVER
	game_ended.emit(reason)
	print("Game ended: ", reason)

func add_evidence(evidence_type: String) -> void:
	if not evidence_type in evidence_found:
		evidence_found.append(evidence_type)
		evidence_collected.emit(evidence_type)
		print("Evidence collected: ", evidence_type)

func get_evidence_count() -> int:
	return evidence_found.size()

func reset_round() -> void:
	evidence_found.clear()
	round_timer = 0.0
	current_state = GameState.INVESTIGATING
