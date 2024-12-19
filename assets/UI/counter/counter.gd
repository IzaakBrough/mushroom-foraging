extends Label

var count : int = 0

func _ready():
	count = int(self.text)

func _process(_delta):
	self.text = str(count)

func plus_count():
	count += 1
	self.text = str(count)

func minus_count():
	count -= 1
	self.text = str(count)
