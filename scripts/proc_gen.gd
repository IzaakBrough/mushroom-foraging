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

# Layers
@onready var water_lay = $TileMap/water
@onready var ground1_lay = $TileMap/ground1
@onready var ground2_lay = $TileMap/ground2
@onready var cliff_lay = $TileMap/cliff
@onready var envi_lay = $TileMap/environment
@onready var other_lay = $TileMap/other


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


@onready var oakTree = preload("res://assets/collectables/environment/tree.tscn")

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
					envi_lay.place_tile(Vector2i(x,y), birch_atlas_arr.pick_random(), 0)
				if noise_val >= -0.1:
					grass_tiles_arr.append(Vector2i(x,y))
					spawn_tiles_arr.append(Vector2i(x,y))
					if noise_val > 0.05:
						# trees
						if noise_val < 0.3 and tree_noise_val > 0.75 and tree_noise_val < 0.85: # oak trees
							envi_lay.place_scene(Vector2i(x, y), oakTree)
							#envi_lay.place_tile(Vector2i(x,y), oak_atlas, 0)
						if noise_val < 0.3 and tree_noise_val < 0.6 and tree_noise_val > 0.75: # birch trees
							envi_lay.place_tile(Vector2i(x,y), birch_atlas_arr.pick_random(), 0)
						
						# shroomies
						if noise_val < 0.35 and shroom_noise_val > 0.89 and tree_noise_val < 0.85: # shroomies
							envi_lay.place_tile(Vector2i(x,y), shroom_atlas_arr.pick_random(), 0)
						ground2_lay.place_tile(Vector2i(x,y), grass_atlas_arr.pick_random())
					if noise_val > 0.3 :
						cliff_tiles_arr.append(Vector2i(x,y))
				
				
				sand_tiles_arr.append(Vector2i(x,y))
				#tile_map.set_cell(ground1_lay, Vector2(x,y), source_id, land_atlas)
			
			water_lay.place_tile(Vector2i(x,y), water_atlas)
	ground1_lay.place_terrain(sand_tiles_arr, ter_sand_int)
	ground1_lay.place_terrain(grass_tiles_arr,ter_grass_int)
	cliff_lay.place_terrain(cliff_tiles_arr,ter_cliff_int)
	#print(noise_arr.max())
	#print(noise_arr.min())
	
	#envi_lay.place_tile(Vector2i(randi_range(-width/2, width/2), randi_range(-height/2, height/2)), )


func _on_inventory_gui_closed() -> void:
	get_tree().paused = false


func _on_inventory_gui_opened() -> void:
	get_tree().paused = true
