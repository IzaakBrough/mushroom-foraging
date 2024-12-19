extends Sprite2D

@onready var tripShader = preload("res://assets/characters/player.tres")
var trip = false




func _on_player_trippy() -> void:
	trip = !trip
	if trip:
		self.material = tripShader
	else:
		self.material = null
