class_name MultiplayerHelper extends Node

const IP_ADDRESS: String = "localhost"
const PORT: int = 5586 	#"SSBG"
const MAX_CLIENTS: int = 8

var peer: ENetMultiplayerPeer

func start_server() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT, MAX_CLIENTS)
	multiplayer.multiplayer_peer = peer
	seat_number=0 #!!!
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	#multiplayer.connection_failed.connect(_on_connection_failed)
	#multiplayer.server_disconnected.connect(_on_server_disconnected)

func start_client() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_client(IP_ADDRESS, PORT)
	multiplayer.multiplayer_peer = peer
	seat_number=1 #!!!
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	#multiplayer.connection_failed.connect(_on_connection_failed)
	#multiplayer.server_disconnected.connect(_on_server_disconnected)	
	
var seat_number: int=0

func _on_connected_to_server():
	#TODO: other players must respond with their own seat number
	# (realistically, host should respond with entire game state)
	Globals.multiplayer_manager.register_player.rpc(seat_number)
