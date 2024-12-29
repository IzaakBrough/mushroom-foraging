class_name TimeSystem extends Node

signal updated
@export var date_time: DateTime
@export var ticks_pr_sec: float = 2.4
@onready var timer = $Timer


func _ready() -> void:
	timer.start()
	#wait(10)

func _on_timer_timeout() -> void:
	date_time.increase_by_sec(ticks_pr_sec)
	updated.emit(date_time)


func _on_player_trippy(trippy) -> void:
	if trippy:
		ticks_pr_sec = ticks_pr_sec * 1.5
	else:
		ticks_pr_sec = ticks_pr_sec / 1.5

func wait(time):
	var count = 0
	while count <= time:
		await updated
		count += 1
		print_debug(count)


func _on_player_2_trippy(trippy) -> void:
	if trippy:
		ticks_pr_sec = ticks_pr_sec * 1.5
	else:
		ticks_pr_sec = ticks_pr_sec / 1.5
