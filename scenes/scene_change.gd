extends Area2D

@export var connected_scene: String
var scene_folder = "res://scenes/"


func _ready() -> void:
	Global.readySceneChange(self)

func _on_body_entered(body) -> void:
	if body is Player:
		scene_manager.change_scene(get_owner(), connected_scene)
		Global.changedScene.emit()
