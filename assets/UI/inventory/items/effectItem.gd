class_name EffectItem extends InventoryItem

@export var effectLen: int = 1
@export var effects = []

func use(player: Player):
	player.trip(effectLen)
	return true

func can_be_used(player: Player) -> bool:
	return true	
