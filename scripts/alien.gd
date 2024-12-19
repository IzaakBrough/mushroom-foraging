extends CharacterBody2D

@export var speed: float = 5
@export var stopDist: float = 9
var player_chase = false
var player = null

@onready var health_bar = $health
var health = 100
var player_in_range = false
var can_be_damaged = true


func  _physics_process(delta: float):
	damaged()
	
	if player_chase and position.distance_to(player.position) > stopDist:
		#position += (player.position - position)/speed
		var change_x = player.position.x - position.x
		var change_y = player.position.y - position.y
		var direction = Vector2(change_x/2, change_y/2)
		velocity = direction * speed
		
		move_and_slide()
		

func _on_chase_entered(body: Node2D) -> void:
	player = body
	player_chase = true


func _on_chase_exited(body: Node2D) -> void:
	player = null
	player_chase = false

func alien():
	pass


func _on_alien_hitbox_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_range = true


func _on_alien_hitbox_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_range = false

func damaged():
	if player_in_range and Global.player_current_attack == true:
		if can_be_damaged:
			health = health - 20
			health_bar.damage(20)
			$damage_cooldown.start()
			can_be_damaged = false
			print("alien health - "+ str(health))
			if health <= 0:
				self.queue_free()
	


func _on_damage_cooldown_timeout() -> void:
	can_be_damaged = true
