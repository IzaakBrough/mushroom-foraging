extends Node

signal zoomChanged

var player_current_attack = false
var current_scene = "world"
var transition_scene = false

var zoom: float = 3.0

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
