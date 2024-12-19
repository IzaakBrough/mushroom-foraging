class_name HealthItem  extends InventoryItem

@export var healAmount: int = 1

func use(player: Player):
	player.heal(healAmount)
	return true

func can_be_used(player: Player) -> bool:
	print_debug(player.currentHealth < player.maxHealth)
	return player.currentHealth < player.maxHealth
