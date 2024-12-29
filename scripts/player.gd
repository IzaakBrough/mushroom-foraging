class_name Player extends CharacterBody2D

@export var SPEED : float = 215.0

@onready var animation_tree = $Sprite2D/AnimationTree

var direction : Vector2 = Vector2.ZERO

# combat
@onready var ui_health = $PlayerUI/health
var enemy_in_range = false
var attack_cooldown = false
var attack_ip = false
var currentHealth = 100
var maxHealth = 100
var player_alive = true

@export var inventory: Inventory
var hotbar: HotBar
var collectableItemEntered = null

@onready var torch = $torch

signal trippy
@onready var distortion = $Camera2D/distortion
@onready var interact_ui: NinePatchRect = $PlayerUI/InteractUI

var tree

func _ready():
	animation_tree.active = true
	inventory.useItem.connect(useItem)
	Global.readyPlayer(self)
	

func getHotbar(hotbarObj):
	hotbar = hotbarObj
	hotbar.moveSelect.connect(moveSelect)
	
func _process(_delta):
	update_animation_parameters()

func _physics_process(_delta):

	direction = Input.get_vector("left", "right","up","down").normalized()
	if direction:
		velocity = direction * SPEED
	else:
		velocity = Vector2.ZERO

	move_and_slide()
	
	eneny_attack()
	
	if currentHealth <= 0:
		player_alive = false
		currentHealth = 0
		get_tree().change_scene_to_file("res://scenes/start_menu.tscn")
		

func _input(_event: InputEvent):
	## tp to spawn
	#if Input.is_action_just_pressed("-"):
		#self.set_position(spawn)
	if Input.is_action_just_pressed("attack"):
		attack()
	if Input.is_action_just_pressed("+"):
		currentHealth += 10
		ui_health.heal(10)
	if Input.is_action_just_pressed("-"):
		currentHealth -= 10
		ui_health.damage(10)
	if collectableItemEntered:
		if Input.is_action_just_pressed("use"):
			collectableItemEntered.collect(inventory)

func update_animation_parameters():
	if(velocity == Vector2.ZERO):
		animation_tree["parameters/conditions/is_idle"] = true
		animation_tree["parameters/conditions/is_moving"] = false
	else:
		animation_tree["parameters/conditions/is_idle"] = false
		animation_tree["parameters/conditions/is_moving"] = true

	if direction != Vector2.ZERO:
		animation_tree["parameters/idle/blend_position"] = direction
		animation_tree["parameters/walk/blend_position"] = direction


func _on_player_hitbox_body_entered(body):
	print(body)
	if body.has_method("alien"):
		enemy_in_range = true

func _on_player_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("alien"):
		enemy_in_range = false

func eneny_attack():
	if enemy_in_range and attack_cooldown == false:
		currentHealth = currentHealth - 10
		ui_health.damage(10)
		attack_cooldown = true
		$attack_cooldown.start()

func player():
	pass


func _on_attack_cooldown_timeout() -> void:
	attack_cooldown = false

func attack():
	Global.player_current_attack = true
	attack_ip = true
	$deal_attack.start()
		

func _on_deal_attack_timeout() -> void:
	$deal_attack.stop()
	Global.player_current_attack = false
	attack_ip = false

func heal(amount: int):
	currentHealth += amount
	# min(maxhealth, currentH)
	if currentHealth > 100:
		currentHealth = 100
	ui_health.heal(amount)

func trip(time: int):
	distortion.visible = true
	trippy.emit(true)
	await get_tree().create_timer(time).timeout
	trippy.emit()
	distortion.visible = false

func useItem(item: InventoryItem):
	if not item.can_be_used(self):return
	if item.use(self) == true:
		inventory.remove_used_item()

func itemEntered(collectable):
	interact_ui.visible = true
	collectableItemEntered = collectable

func itemExited(collectable):
	interact_ui.visible = false
	collectableItemEntered = null

func moveSelect(item: InventoryItem):
	if item:
		if item.name == "torch":
			torch.visible = true
		else:
			torch.visible = false 
	
