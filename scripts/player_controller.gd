extends CharacterBody3D

signal sanity_changed(value: float)
signal equipment_changed(equipment_name: String)

@onready var camera: Camera3D = $Head/Camera3D
@onready var head: Node3D = $Head
@onready var interaction_area: Area3D = $Head/InteractionArea
@onready var interaction_col: CollisionShape3D = $Head/InteractionArea/InteractionCollision
@onready var flashlight: SpotLight3D = $Head/Camera3D/Flashlight

var gravity: float = 9.8
var speed: float = 5.0
var jump_velocity: float = 4.5
var mouse_sensitivity: float = 0.002

var sanity: float = 100.0
var max_sanitiy: float = 100.0
var sanity_drain_rate: float = 2.0

var current_equipment: String = ""
var equipment_in_range: Node = null

@rpc("call_local")
func set_position(new_pos: Vector3) -> void:
	global_position = new_pos

@rpc("call_local")
func set_rotation(new_rot: Vector3) -> void:
	head.rotation = Vector3(new_rot.x, 0, 0)
	rotation.y = new_rot.y

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	interaction_area.area_entered.connect(_on_interaction_area_entered)
	interaction_area.area_exited.connect(_on_interaction_area_exited)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(-event.relative.y * mouse_sensitivity)
		head.rotation.x = clamp(head.rotation.x, -PI/2, PI/2)
		
		if multiplayer.is_server():
			set_rotation.rpc(Vector3(head.rotation.x, rotation.y, 0))

func _process(delta: float) -> void:
	if not is_multiplayer_authority():
		return
	
	update_sanitiy(delta)
	
	if Input.is_action_just_pressed("interact"):
		interact()
	
	if Input.is_action_just_pressed("toggle_flashlight"):
		toggle_flashlight()

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority():
		return
	
	var input_dir = Vector3.ZERO
	if Input.is_action_pressed("move_forward"):
		input_dir.z -= 1
	if Input.is_action_pressed("move_backward"):
		input_dir.z += 1
	if Input.is_action_pressed("move_left"):
		input_dir.x -= 1
	if Input.is_action_pressed("move_right"):
		input_dir.x += 1
	
	var move_dir = (transform.basis * Vector3(input_dir.x, 0, input_dir.z)).normalized()
	velocity.x = move_dir.x * speed
	velocity.z = move_dir.z * speed
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	move_and_slide()
	
	if multiplayer.is_server():
		set_position.rpc(global_position)

func update_sanitiy(delta: float) -> void:
	var is_in_dark = not get_viewport().get_camera_3d().environment.ambient_light_source == Environment.AMBIENT_LIGHT_SKY
	var drain_rate = sanity_drain_rate
	
	if is_in_dark:
		sanity -= drain_rate * delta
	
	sanity = clamp(sanity, 0, max_sanitiy)
	sanity_changed.emit(sanity)

func interact() -> void:
	if equipment_in_range:
		print("Interacting with: ", equipment_in_range.name)
		equipment_in_range.use()

func toggle_flashlight() -> void:
	if flashlight:
		flashlight.visible = not flashlight.visible

func _on_interaction_area_entered(area: Area3D) -> void:
	if area.get_parent().has_method("use"):
		equipment_in_range = area.get_parent()
		print("Equipment in range: ", equipment_in_range.name)

func _on_interaction_area_exited(area: Area3D) -> void:
	if equipment_in_range == area.get_parent():
		equipment_in_range = None
