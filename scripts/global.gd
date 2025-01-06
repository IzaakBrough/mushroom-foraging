extends Node

signal zoomChanged

@onready var sceneNode = $scene_change

var tilemap

var player
var hotbar

var player_current_attack = false
var current_scene = "world"
var transition_scene = false

var sceneChange
signal changedScene

var zoom: float = 3.0

func _ready() -> void:
	pass
	#self.changedScene.connect()


func finish_sceneChange():
	if transition_scene == true:
		transition_scene = false
		if current_scene == "world":
			current_scene = "oak_house"
			print_debug(current_scene)
		if current_scene == "oak_house":
			current_scene = "world"
		

func changeZoom(val):
	zoom = val
	zoomChanged.emit()

func readySceneChange(sc):
	sceneChange = sc
	print_debug(sceneNode)

func readyPlayer(playerObj: Player):
	player = playerObj

func readyHotbar(hotbarObj: HotBar):
	hotbar = hotbarObj 
	player.getHotbar(hotbar)

func readyTilemap(tm: TileMap):
	tilemap = tm
