extends BaseScene

@onready var health = $CanvasLayer/UserInterface/health

func _ready():
	super()


func _on_inventory_gui_closed() -> void:
	get_tree().paused = false


func _on_inventory_gui_opened() -> void:
	get_tree().paused = true
