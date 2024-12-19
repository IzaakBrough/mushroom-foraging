extends Button

@onready var backSprite: Sprite2D = $background
@onready var container: CenterContainer = $CenterContainer

@onready var inventory = preload("res://assets/UI/inventory/playerInventory.tres")

var itemStack: ItemStack
var index: int

func insert(iStack: ItemStack):
	itemStack = iStack
	backSprite.frame = 1
	container.add_child(itemStack)
	
	if !itemStack.inventorySlot || inventory.slots[index] == itemStack.inventorySlot:
		return
	
	inventory.insertSlot(index, itemStack.inventorySlot)

func takeItem():
	var item = itemStack
	
	inventory.removeSlot(itemStack.inventorySlot)
	
	clear()
	
	return item

func isEmpty():
	return !itemStack

func clear():
	if itemStack:
		container.remove_child(itemStack)
		itemStack = null
	backSprite.frame = 0
