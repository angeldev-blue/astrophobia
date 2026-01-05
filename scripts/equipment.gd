extends Area3D

signal used(player: Node3D)
signal equipped(player: Node3D)
signal unequipped()

@export var equipment_name: String = "Base Equipment"
@export var interactable: bool = true
@export var pickupable: bool = true

var is_picked_up: bool = false
var owner_player: Node3D = null

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func use() -> void:
	print("Using equipment: ", equipment_name)
	perform_action()

func perform_action() -> void:
	pass

func pick_up(player: Node3D) -> void:
	if not pickupable or is_picked_up:
		return
	
	is_picked_up = true
	owner_player = player
	equipped.emit(player)
	print(equipment_name, " picked up by ", player.name)

func drop() -> void:
	is_picked_up = false
	owner_player = None
	unequipped.emit()
	print(equipment_name, " dropped")

func _on_area_entered(area: Area3D) -> void:
	if area.name == "InteractionArea" and pickupable and not is_picked_up:
		var player = area.get_parent().get_parent()
		pick_up(player)

func _on_area_exited(area: Area3D) -> void:
	pass
