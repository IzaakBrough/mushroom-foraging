class_name HotBar extends NinePatchRect

#@export var tileMap: TileMap
@export var inventory: Inventory = preload("res://assets/UI/inventory/playerInventory.tres")
@onready var slots: Array = $container.get_children()
@onready var selecta: Sprite2D = $selecta

var torch = preload("res://assets/collectables/torch.tscn")

var tileMap

signal moveSelect

var currentSlot:int = 0
var selectaItem:InventoryItem
var selectaSlot: InventorySlot

func _ready():
	update()
	inventory.updated.connect(update)
	selectaSlot = inventory.slots[currentSlot]
	selectaItem = selectaSlot.item
	Global.readyHotbar(self)
	tileMap = Global.tilemap


func update():
	for i in range(slots.size()):
		var inventory_slot: InventorySlot = inventory.slots[i]
		slots[i].update_to_slot(inventory_slot)
	selectaItem = inventory.slots[currentSlot].item
	#if selectaItem: print(selectaItem.name)

func moveSelecta():
	currentSlot = (currentSlot + 1) % slots.size() # cycle through slots
	selecta.global_position = slots[currentSlot].global_position # move sprite
	var inventory_slot: InventorySlot = inventory.slots[currentSlot]
	selectaItem = inventory_slot.item
	moveSelect.emit(selectaItem)
	
func _unhandled_input(event: InputEvent):
	if event.is_action_pressed("use_item"):
		print_debug("use item")
		selectaItem = inventory.slots[currentSlot].item
		if selectaItem:
			if selectaItem.name == "hoe":
				if tileMap.farming_state:
					tileMap.till()
				update()
				pass
			if selectaItem.name == "torch":
				tileMap.placeItem(torch)
				update()
				pass

			if selectaItem.name == "blueBerrySeeds":
				if tileMap.farming_state:
					if tileMap.plant(selectaSlot.amount):
						selectaSlot.amount -= 1 # needs to remove when <0
						if selectaSlot.amount <= 0:
							inventory.removeSlot(selectaSlot)
					update()
					pass
		print_debug(selectaItem)
		inventory.useItem_index(currentSlot)
	if event.is_action_pressed("move_selecta"):
		moveSelecta()
