class_name TrippyItem extends InventoryItem

@export var tripLen: int = 1

func use(player: Player):
	player.trip(tripLen)
	return true

func can_be_used(player: Player) -> bool:
	return true	
