extends Resource

class_name InventoryItem

@export var name: String = ""
@export var texture: Texture2D
@export var maxStack: int
var tool:String

func use(player: Player):
	pass

func can_be_used(player: Player):
	return false
