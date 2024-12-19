extends Control

var paused = false

func resume():
	paused = false
	get_tree().paused = false
	$AnimationPlayer.play_backwards("pause")
	$MarginContainer/VBoxContainer.visible = false
	
func pause():
	paused = true
	get_tree().paused = true
	$AnimationPlayer.play("pause")
	$MarginContainer/VBoxContainer.visible = true

func _on_volume_value_changed(value: float) -> void:
	if paused == true:
		AudioServer.set_bus_volume_db(0, value)


func _on_mute_toggled(toggled_on: bool) -> void:
	if paused == true:
		AudioServer.set_bus_mute(0, toggled_on)

func _on_pause_pressed() -> void:
	if paused == false:
		pause()
	elif paused == true:
		resume()


func _on_zoom_value_changed(value: float) -> void:
	if paused == true:
		Global.changeZoom(value)
