extends Camera2D




# Called when the node enters the scene tree for the first time.
func _ready():
	var globalZoom = Global.zoom
	self.zoom = Vector2(globalZoom, globalZoom)
	Global.zoomChanged.connect(changeZoom)

func changeZoom():
	var globalZoom = Global.zoom
	self.zoom = Vector2(globalZoom, globalZoom)
