extends TileMap

# Nodes
@onready var tile_map = self
@onready var camera_2d = $/root/proc_gen/Player/Camera2D
@onready var proc_gen = $/root/proc_gen

var source_id = 0
var collectable_id = 2

var player: Player

## Time
@export var timeSystem:TimeSystem

# Farming - custom data
var can_place_seeds_cust_data = "can_place_seeds"
var can_place_dirt_cust_data = "can_place_dirt"
var shroom_cust_data = "mushroom"
var shroomType_cust_data = "shroomType"
var plant_cust_data = "plant"
var crop_cust_data = "crop"
var tree_cust_data = "tree"

## Items
var inventory: Inventory
#@onready var farmItem: FarmItem

@onready var oakItem = preload("res://assets/collectables/oak.tscn")
@onready var birchItem = preload("res://assets/collectables/birch.tscn")

@onready var shroomFly_res = preload("res://assets/UI/inventory/items/shroom_fly.tres")
@onready var shroomGem_res = preload("res://assets/UI/inventory/items/shroom_gem.tres")
@onready var shroomPan_res = preload("res://assets/UI/inventory/items/shroom_pan.tres")
@onready var shroomBlush_res = preload("res://assets/UI/inventory/items/shroom_blusher.tres")
@onready var shroomField_res = preload("res://assets/UI/inventory/items/shroom_field.tres")
@onready var shroomPoly_res = preload("res://assets/UI/inventory/items/shroom_polypore.tres")
@onready var shroomBurner_res = preload("res://assets/UI/inventory/items/shroom_burner.tres")
@onready var shroomPuff_res = preload("res://assets/UI/inventory/items/shroom_puffball.tres")

@onready var blueBerry_res = preload("res://assets/UI/inventory/items/blueBerry.tres")
@onready var bluebSeeds_res = preload("res://assets/UI/inventory/items/blueBerrySeeds.tres")

# Layers
var water_lay = 0
var ground1_lay = 1
var ground2_lay = 2
var cliff_lay = 3
var envi_lay = 4

var farming_state = false

var dirt_tiles = []

# UI
@onready var ui = $/root/proc_gen/CanvasLayer/UserInterface

@onready var fly_shroom_count = $/root/proc_gen/CanvasLayer/UserInterface/fly_count/count

var tileMousePos

var zoom = 2

func _ready():
	Global.changedScene.connect(readyPlayer)
	Global.readyTilemap(self)
	#SceneManager.changeScene.connect("readyPlayer")
	#farmItem.farm.connect()

func readySceneChange():
	var sm = Global.sceneChange
	sm.changeScene.connect("readyPlayer")

func readyPlayer(p):
	player = p
	inventory = player.inventory


	#set_cell(5, tile, 1, Vector2i(17,21))
func _process(delta: float):
	var mp = local_to_map(get_global_mouse_position())
	if tileMousePos != mp and tileMousePos:
		updatePointer(tileMousePos, mp)
		tileMousePos = mp
		pass
	tileMousePos = mp

func updatePointer(tileMousePos, mp):
	tile_map.set_cell(5, tileMousePos)
	tile_map.set_cell(5, mp, 1, Vector2i(17,21))

	# Player inputs and actions
func _input(_event):
	# Farming modes
	if Input.is_action_just_pressed("farm"):
		if farming_state:
			farming_state = false
			ui.farming.visible = false
		else:
			farming_state = true
			ui.farming.visible = true

	#Placing
	if Input.is_action_just_pressed("place_shroom"):
		var mouse_pos : Vector2 = get_global_mouse_position()
		var tile_mouse_pos : Vector2i = tile_map.local_to_map(mouse_pos)
		if custom_data_fetch(tile_mouse_pos, can_place_seeds_cust_data, ground2_lay) and fly_shroom_count.count>0:
			if !custom_data_fetch(tile_mouse_pos, shroom_cust_data, envi_lay):
				var atlas_coord : Vector2i = Vector2i(16,20)
				var level : int = 0
				var final_shroom_level : int = 3
				handle_mushroom(tile_mouse_pos, level, atlas_coord, final_shroom_level, true)

	# Click events
	if Input.is_action_just_pressed("click"):
		var mouse_pos : Vector2 = get_global_mouse_position()
		var tile_mouse_pos : Vector2i = tile_map.local_to_map(mouse_pos)
		# Harvesting events
		harvest(mouse_pos, tile_mouse_pos)

func custom_data_fetch(tile_mouse_pos, custom_data_layer, layer):
	var tile_data : TileData = tile_map.get_cell_tile_data(layer, tile_mouse_pos)
	if tile_data:
		return tile_data.get_custom_data(custom_data_layer)
	else:
		return false

func handle_seed(tile_map_pos, level, atlas_coord, final_seed_level):
	tile_map.set_cell(envi_lay, tile_map_pos, source_id, atlas_coord)
	var crop = tile_map.get_cell_tile_data(envi_lay, tile_map_pos)
	crop.set_custom_data("crop", true)
	
	await timeSystem.wait(30)
	
	if level == final_seed_level:
		return
	else:
		var new_atlas : Vector2i = Vector2i(atlas_coord.x + 1,atlas_coord.y)
		handle_seed(tile_map_pos, level + 1, new_atlas, final_seed_level)

func handle_mushroom(tile_map_pos, level, atlas_coord, final_shroom_level, fst):
	if fst == true:
		fly_shroom_count.minus_count()
	tile_map.set_cell(envi_lay, tile_map_pos, source_id, atlas_coord)
	var crop = tile_map.get_cell_tile_data(envi_lay, tile_map_pos)
	crop.set_custom_data("crop", true)
	await get_tree().create_timer(5.0).timeout
	
	if level == final_shroom_level:
		return
	else:
		var new_atlas : Vector2i = Vector2i(atlas_coord.x + 1,atlas_coord.y)
		handle_mushroom(tile_map_pos, level + 1, new_atlas, final_shroom_level, false)

func collect(inventory: Inventory, itemRes):
	inventory.insert(itemRes)

func harvest(mouse_pos, tile_mouse_pos):
	 #Harvesting crops
	if custom_data_fetch(tile_mouse_pos, "crop", envi_lay):
		if custom_data_fetch(tile_mouse_pos, shroom_cust_data, envi_lay):
			var shroom_luck = ["SHROOM", null, null]
			if custom_data_fetch(tile_mouse_pos, shroom_cust_data, envi_lay) == 4:
				tile_map.set_cell(envi_lay, tile_mouse_pos, source_id)
				
				fly_shroom_count.plus_count()
				while shroom_luck.pick_random():
						fly_shroom_count.plus_count()
						print("bonus shroom")
		elif custom_data_fetch(tile_mouse_pos, plant_cust_data, envi_lay):
			berry_harvest(custom_data_fetch(tile_mouse_pos, plant_cust_data, envi_lay),tile_mouse_pos)
		# Harvesting generated items
	else:
		# shrooms
		if custom_data_fetch(tile_mouse_pos, shroom_cust_data, envi_lay):
			if custom_data_fetch(tile_mouse_pos, shroomType_cust_data, envi_lay):
				var shroomType = custom_data_fetch(tile_mouse_pos, shroomType_cust_data, envi_lay)
				if shroomType == "fly":
					collect(player.inventory, shroomFly_res)
				elif  shroomType == "gem":
					collect(player.inventory, shroomGem_res)
				elif  shroomType == "pan":
					collect(player.inventory, shroomPan_res)
				elif  shroomType == "blush":
					collect(player.inventory, shroomBlush_res)
				elif  shroomType == "field":
					collect(player.inventory, shroomField_res)
				elif  shroomType == "burner":
					collect(player.inventory, shroomBurner_res)
				elif  shroomType == "poly":
					collect(player.inventory, shroomPoly_res)
				elif  shroomType == "puff":
					collect(player.inventory, shroomPuff_res)
			tile_map.set_cell(envi_lay, tile_mouse_pos, source_id)
			fly_shroom_count.plus_count()
			# trees
		if custom_data_fetch(tile_mouse_pos, tree_cust_data, envi_lay):
			if custom_data_fetch(tile_mouse_pos, tree_cust_data, envi_lay) == 1:
				tile_map.set_cell(envi_lay, tile_mouse_pos, source_id)
				var object = oakItem.instantiate()
				tile_map.add_child(object)
				object.position = mouse_pos
			elif custom_data_fetch(tile_mouse_pos, tree_cust_data, envi_lay) == 2:
				tile_map.set_cell(envi_lay, tile_mouse_pos, source_id)
				var object = birchItem.instantiate()
				tile_map.add_child(object)
				object.position = mouse_pos

#func farm(isTool):
	#if isTool:
		#till()
	#else:
		#plant()

func till():
	var mouse_pos : Vector2 = get_global_mouse_position()
	var tile_mouse_pos : Vector2i = tile_map.local_to_map(mouse_pos)
	if custom_data_fetch(tile_mouse_pos, can_place_dirt_cust_data, ground2_lay):
		dirt_tiles.append(tile_mouse_pos)
		tile_map.set_cells_terrain_connect(ground2_lay, dirt_tiles, 2,0)

func plant(seedCount):
	var mouse_pos : Vector2 = get_global_mouse_position()
	var tile_mouse_pos : Vector2i = tile_map.local_to_map(mouse_pos)
	var atlas_coord : Vector2i = Vector2i(11,1)
	if custom_data_fetch(tile_mouse_pos, can_place_seeds_cust_data, ground2_lay) and seedCount>0:
		if !custom_data_fetch(tile_mouse_pos, plant_cust_data, envi_lay):
			var level : int = 0
			var final_seed_level : int = 3
			handle_seed(tile_mouse_pos, level, atlas_coord, final_seed_level)
			return true

func berry_harvest(custom_data_fetch, tile_mouse_pos):
	if custom_data_fetch ==4 :
		tile_map.set_cell(envi_lay, tile_mouse_pos, source_id)
		inventory.plantLuck(blueBerry_res, bluebSeeds_res)
		

func shroom_luck():
	pass
