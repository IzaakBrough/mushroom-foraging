class_name BaseScene extends Node

@onready var player : Player = $Player
@onready var enter_marker: Node2D = $EntranceMarkers

func _ready() -> void:
	if scene_manager.player:
		if player:
			player.queue_free()
		
		player = scene_manager.player
		add_child(player)
	position_player()

func position_player():
	var lastScene = scene_manager.lastScene_name
	if lastScene.is_empty():
		lastScene = "any"
	for entrance in enter_marker.get_children():
		if entrance is Marker2D and entrance.name == "any" or entrance.name == lastScene:
			player.global_position = entrance.global_position
