class_name Health extends ProgressBar

@export var healthBar = 100

func update(health):
	healthBar = health
	self.value = health

func damage(damage):
	healthBar -= damage
	self.value = healthBar
	if healthBar < 0:
		pass
	
func heal(health):
	healthBar += health
	if healthBar > 100:
		healthBar = 100
	self.value = healthBar
