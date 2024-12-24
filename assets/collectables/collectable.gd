extends Area2D

@export var itemRes: InventoryItem
var player = scene_manager.player

func collect(inventory: Inventory):
	inventory.insert(itemRes)
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.itemEntered(self)
		#collect(body.inventory)


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		body.itemExited(self)
