extends Sprite2D

var distort = false

func addDistort():
	distort = true
	self.visible = true

func removeDistort():
	distort = false
	self.visible = false
