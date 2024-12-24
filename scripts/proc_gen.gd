extends Node2D
# Noise maps
@export var noise_height_text : NoiseTexture2D
@export var noise_tree_text : NoiseTexture2D
@export var noise_shroom_text : NoiseTexture2D

# Noise vars
var noise : Noise
var tree_noise : Noise
var shroom_noise : Noise
var noise_arr = []

# Size of generation
var width : int = 200
var height : int = 200

# Nodes
@onready var tile_map = $TileMap
@onready var camera_2d = $Player/Camera2D

var source_id = 0
var water_atlas = Vector2i(0,1)
var land_atlas = Vector2i(0,0)


# Atlas positions
var grass_atlas_arr = [Vector2i(0,0),Vector2i(0,0),Vector2i(1,0),Vector2i(1,0),Vector2i(2,0),Vector2i(2,0),Vector2i(3,0),Vector2i(3,0),Vector2i(4,0),Vector2i(5,0),Vector2i(0,0)]
var birch_atlas_arr = [Vector2i(12,2),Vector2i(15,2)]
var birch_poly_atlas = Vector2i(18, 19)
var oak_atlas = Vector2i(15,6)
var shroom_atlas = Vector2i(19, 20)
var shroom_atlas_arr = [Vector2i(16,19), Vector2i(17,19), Vector2i(19,19), Vector2i(19, 20), Vector2i(19, 21), Vector2i(19, 22), Vector2i(19, 23)]
var blueb_atlas = Vector2i(14,1)

# Layers
var water_lay = 0
var ground1_lay = 1
var ground2_lay = 2
var cliff_lay = 3
var envi_lay = 4
var other_lay = 5

# Tiles
var sand_tiles_arr = []
var ter_sand_int = 0

var grass_tiles_arr = []
var ter_grass_int = 1

var cliff_tiles_arr = []
var ter_cliff_int = 3

@export var spawn_tiles_arr = []

func _ready():
	noise_height_text.noise.seed = randi_range(-500, 500)
	noise_tree_text.noise.seed = randi_range(-500, 500)
	noise_shroom_text.noise.seed = randi_range(-500, 500)
	noise = noise_height_text.noise
	tree_noise = noise_tree_text.noise
	shroom_noise = noise_shroom_text.noise
	
	
	generate_world()

func generate_world():
	for x in range(-width/2, width/2):
		for y in range(-height/2, height/2):
			var noise_val = noise.get_noise_2d(x,y)
			var tree_noise_val = tree_noise.get_noise_2d(x,y)
			var shroom_noise_val = shroom_noise.get_noise_2d(x,y)
			
			noise_arr.append(tree_noise_val)
			# placing ground
			if noise_val > -0.2:
				if noise_val > -0.1 and noise_val < 0.1 and tree_noise_val > 0.8: # birch trees
					tile_map.set_cell(envi_lay, Vector2i(x,y), source_id, birch_atlas_arr.pick_random())
				if noise_val >= -0.1:
					grass_tiles_arr.append(Vector2i(x,y))
					spawn_tiles_arr.append(Vector2i(x,y))
					if noise_val > 0.05:
						# trees
						if noise_val < 0.3 and tree_noise_val > 0.75 and tree_noise_val < 0.85: # oak trees
							tile_map.set_cell(envi_lay, Vector2i(x,y),source_id, oak_atlas)
						if noise_val < 0.3 and tree_noise_val < 0.6 and tree_noise_val > 0.75: # birch trees
							tile_map.set_cell(envi_lay, Vector2i(x,y), source_id, birch_atlas_arr.pick_random())
						
						# shroomies
						if noise_val < 0.35 and shroom_noise_val > 0.89 and tree_noise_val < 0.85: # shroomies
							tile_map.set_cell(envi_lay, Vector2i(x,y),source_id, shroom_atlas_arr.pick_random())
						tile_map.set_cell(ground2_lay, Vector2i(x,y),source_id, grass_atlas_arr.pick_random())
					if noise_val > 0.3 :
						cliff_tiles_arr.append(Vector2i(x,y))
				
				
				sand_tiles_arr.append(Vector2i(x,y))
				#tile_map.set_cell(ground1_lay, Vector2(x,y), source_id, land_atlas)
			
			tile_map.set_cell(water_lay, Vector2(x,y), source_id, water_atlas)
	tile_map.set_cells_terrain_connect(ground1_lay,sand_tiles_arr,ter_sand_int,0)
	tile_map.set_cells_terrain_connect(ground1_lay,grass_tiles_arr,ter_grass_int,0)
	tile_map.set_cells_terrain_connect(cliff_lay,cliff_tiles_arr,ter_cliff_int,0)
	#print(noise_arr.max())
	#print(noise_arr.min())


func _on_inventory_gui_closed() -> void:
	get_tree().paused = false


func _on_inventory_gui_opened() -> void:
	get_tree().paused = true
