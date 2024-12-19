extends Resource

class_name Inventory

signal updated
signal useItem

@export var slots: Array[InventorySlot]
var last_used_item_index: int = -1

## insert items into inventory
func insert(item: InventoryItem):
	for slot in slots:
		if slot.item == item and slot.amount<item.maxStack:
			slot.amount += 1
			updated.emit()
			return
	for i in range(slots.size()):
		if !slots[i].item:
			slots[i].item = item
			slots[i].amount = 1
			updated.emit()
			return	

func insertMulti(item: InventoryItem, val):
	for slot in slots:
		if slot.item == item and slot.amount<item.maxStack:
			slot.amount += val
			updated.emit()
			return
	for i in range(slots.size()):
		if !slots[i].item:
			slots[i].item = item
			slots[i].amount = val
			updated.emit()
			return	
#func getSlot(inventorySlot: InventorySlot):


func removeSlot(inventorySlot: InventorySlot):
	var index = slots.find(inventorySlot)
	if index < 0: return
	
	remove_index(index)

func remove_index(index: int):
	slots[index] = InventorySlot.new()
	updated.emit()

func insertSlot(index: int, inventorySlot: InventorySlot):
	slots[index] = inventorySlot
	updated.emit()

func plantLuck(fruit: InventoryItem, seeds: InventoryItem):
	var seed_luck = ["SEED", null, null]
	var fruit_luck = [null, null, "BERRY", null, null, null]
	var seedAm = 1
	var fruitAm = 1
	while seed_luck.pick_random():
		seedAm += 1
		print("bonus seed")
	while fruit_luck.pick_random():
		fruitAm += 1
		print("bonus fruit")
	insertMulti(fruit, fruitAm)
	insertMulti(seeds, seedAm)

func useItem_index(index: int):
	if index < 0 || index >= slots.size() || !slots[index].item: return
	
	var slot = slots[index]
	##### ??? 12:30
	last_used_item_index = index
	useItem.emit(slot.item)
	#remove_used_item()
	
	#if slot.item.name == "blueBerrySeeds":
		#return
	#if slot.item.name == "hoe":
		#return
	
func remove_used_item() -> void:
	if last_used_item_index < 0: return
	var slot = slots[last_used_item_index]
	
	if slot.amount > 1:  # only remove 1 item if stacked
		slot.amount -= 1
		updated.emit()
		return
	
	remove_index(last_used_item_index)
