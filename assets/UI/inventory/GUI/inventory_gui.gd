extends Control

signal opened
signal closed

var isOpen: bool = false

@onready var inventory:Inventory = preload("res://assets/UI/inventory/playerInventory.tres")
@onready var ItemStackClass = preload("res://assets/UI/inventory/GUI/item_stack.tscn")
@onready var hotbar_slots: Array = $NinePatchRect/Hotbar.get_children()
@onready var slots: Array = hotbar_slots + $NinePatchRect/Inventory.get_children()

var itemInHand: ItemStack

func _ready():
	connectSlots()
	inventory.updated.connect(update)
	update()

func connectSlots():
	for i in range(slots.size()):
		var slot = slots[i]
		slot.index = i
		
		var callable = Callable(onSlotClicked)
		callable = callable.bind(slot)
		slot.pressed.connect(callable)

func update():
	for i in range(min(inventory.slots.size(), slots.size())):
		var inventorySlot: InventorySlot = inventory.slots[i]
		
		if !inventorySlot.item:
			slots[i].clear()
			continue
		
		var itemStack: ItemStack = slots[i].itemStack
		if !itemStack:
			itemStack = ItemStackClass.instantiate()
			slots[i].insert(itemStack)
		
		itemStack.inventorySlot = inventorySlot
		itemStack.update()

## Show or Hide GUI
func open():
	visible = true
	isOpen = true
	opened.emit()
func close():
	visible = false
	isOpen = false
	closed.emit()
## Slot clicked events:
func onSlotClicked(slot):
	if slot.isEmpty():
		if !itemInHand: return
		
		insertItemInSlot(slot)
		return
	if !itemInHand:
		takeItemFromSlot(slot)
		return
	if slot.itemStack.inventorySlot.item.name == itemInHand.inventorySlot.item.name:
		stackItems(slot)
		return
	swapItems(slot)

# take item from slot into hand
func takeItemFromSlot(slot):
	itemInHand = slot.takeItem()
	add_child(itemInHand)
	updateItemInHand()
# take item from hand into slot
func insertItemInSlot(slot):
	var item = itemInHand
	remove_child(itemInHand)
	itemInHand = null
	
	slot.insert(item)
# swap item in hand with slot item
func swapItems(slot):
	var tmpItem = slot.takeItem()
	
	insertItemInSlot(slot)
	
	itemInHand = tmpItem
	add_child(itemInHand)
	updateItemInHand()
# stacks if item in hand = item in slot
func stackItems(slot):
	var slotItem: ItemStack = slot.itemStack
	var maxVal = slotItem.inventorySlot.item.maxStack
	var totalVal = slotItem.inventorySlot.amount + itemInHand.inventorySlot.amount
	
	if slotItem.inventorySlot.amount == maxVal:
		swapItems(slot)
		return
	if totalVal <= maxVal:
		slotItem.inventorySlot.amount = totalVal
		remove_child(itemInHand)
		itemInHand = null
	else:
		slotItem.inventorySlot.amount = maxVal
		itemInHand.inventorySlot.amount = totalVal - maxVal
	slotItem.update()
	if itemInHand: itemInHand.update()

func updateItemInHand():
	if !itemInHand: return
	itemInHand.global_position = get_global_mouse_position() - itemInHand.size / 2

func _input(event: InputEvent):
	updateItemInHand()
