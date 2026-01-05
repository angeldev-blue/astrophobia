extends Node

signal connected_to_server()
signal disconnected_from_server()
signal player_connected(peer_id: int)
signal player_disconnected(peer_id: int)

var is_server: bool = false
var server_port: int = 7000
var max_peers: int = 4
var peer: ENetMultiplayerPeer = null

func _ready() -> void:
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.server_disconnected.connect(_on_server_disconnected)
	print("NetworkManager initialized")

func host_game(port: int = 7000) -> void:
	peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(port, max_peers)
	if error != OK:
		print("Failed to create server: ", error)
		return
	
	multiplayer.multiplayer_peer = peer
	is_server = true
	print("Server started on port ", port)

func join_game(ip: String, port: int = 7000) -> void:
	peer = ENetMultiplayerPeer.new()
	var error = peer.create_client(ip, port)
	if error != OK:
		print("Failed to create client: ", error)
		return
	
	multiplayer.multiplayer_peer = peer
	is_server = false
	print("Connecting to server ", ip, ":", port)

func disconnect_network() -> void:
	if peer:
		peer.close()
		peer = null
		is_server = false

func _on_peer_connected(peer_id: int) -> void:
	print("Peer connected: ", peer_id)
	player_connected.emit(peer_id)

func _on_peer_disconnected(peer_id: int) -> void:
	print("Peer disconnected: ", peer_id)
	player_disconnected.emit(peer_id)

func _on_connected_to_server() -> void:
	print("Connected to server")
	connected_to_server.emit()

func _on_connection_failed() -> void:
	print("Failed to connect to server")

func _on_server_disconnected() -> void:
	print("Disconnected from server")
	disconnected_from_server.emit()
