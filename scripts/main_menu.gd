extends Control

@onready var host_button: Button = $VBoxContainer/HostButton
@onready var join_button: Button = $VBoxContainer/JoinButton
@onready var settings_button: Button = $VBoxContainer/SettingsButton
@onready var quit_button: Button = $VBoxContainer/QuitButton
@onready var ip_line_edit: LineEdit = $VBoxContainer/IPLineEdit
@onready var port_spin_box: SpinBox = $VBoxContainer/PortSpinBox

func _ready() -> void:
	host_button.pressed.connect(_on_host_pressed)
	join_button.pressed.connect(_on_join_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _on_host_pressed() -> void:
	var port = int(port_spin_box.value)
	NetworkManager.host_game(port)
	print("Hosting game on port ", port)
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_join_pressed() -> void:
	var ip = ip_line_edit.text
	var port = int(port_spin_box.value)
	NetworkManager.join_game(ip, port)
	print("Joining game at ", ip, ":", port)

func _on_settings_pressed() -> void:
	print("Settings")

func _on_quit_pressed() -> void:
	get_tree().quit()
