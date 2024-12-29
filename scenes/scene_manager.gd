class_name SceneManager extends Node

var player: Player
var lastScene_name: String

var scene_dir_path = "res://scenes/"

func change_scene(from, toScene_name: String):
	lastScene_name = from.name
	
	player = from.player
	player.get_parent().remove_child(player)
	
	var full_path = scene_dir_path + toScene_name + ".tscn"
	from.get_tree().call_deferred("change_scene_to_file", full_path)
	
	player
