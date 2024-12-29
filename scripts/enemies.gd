extends Node2D

@onready var alien = preload("res://assets/characters/alien.tscn")
var player: Player

@export var spawnChance: int = 20
var spawn: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#var x = alien.instantiate()
	#x.position = player.position
	#get_parent().get_node("enemies").add_child(x)
	player = Global.player
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _night_sig() -> void:
	spawn = (spawn + 1) % spawnChance
	print(spawn)
	if spawn == randi_range(0, spawnChance-1):
		var x = alien.instantiate()
		x.position = player.position  + Vector2(randi_range(-40, 40), randi_range(-40, 40))
		get_parent().get_node("enemies").add_child(x)
		
		



func night_sig() -> void:
	spawn = (spawn + 1) % spawnChance
	print(spawn)
	if spawn == randi_range(0, spawnChance-1):
		var x = alien.instantiate()
		get_parent().get_node("enemies").add_child(x)
		x.position = player.position + Vector2(randi_range(-40, 40), randi_range(-40, 40))
		
