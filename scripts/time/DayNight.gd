extends DirectionalLight2D

@export var dawnColour: Color
@export var dayColour: Color
@export var duskColour: Color
@export var nightColour: Color
@export var dawnStart: DateTime
@export var dayStart: DateTime
@export var duskStart: DateTime
@export var nightStart: DateTime

@export var transitionTime: int = 30	# in minutes
var in_transition: bool = false

@export var timeSystem: TimeSystem

enum DayState {DAWN, DAY, DUSK, NIGHT}
var current_state: DayState = DayState.DAY

signal dawnSig
signal daySig
signal duskSig
signal nightSig

@onready var time_map: Dictionary = {
	DayState.DAWN: dawnStart,
	DayState.DAY: dayStart,
	DayState.DUSK: duskStart,
	DayState.NIGHT: nightStart,
}

@onready var transition_map: Dictionary = {
	DayState.DAWN: DayState.DAY,
	DayState.DAY: DayState.DUSK,
	DayState.DUSK: DayState.NIGHT,
	DayState.NIGHT: DayState.DAWN,
}

@onready var colour_map: Dictionary = {
	DayState.DAWN: dawnColour,
	DayState.DAY: dayColour,
	DayState.DUSK: duskColour,
	DayState.NIGHT: nightColour,
}

@onready var signal_map: Dictionary = {
	DayState.DAWN: dawnSig,
	DayState.DAY: daySig,
	DayState.DUSK: duskSig,
	DayState.NIGHT: nightSig,
}

func _ready() -> void:
	var diffDayStart = timeSystem.date_time.diff_without_days(dayStart)
	var diffNightStart = timeSystem.date_time.diff_without_days(nightStart)
	
	if  diffDayStart < 0 || diffNightStart > 0:
		current_state = DayState.NIGHT

func update(gameTime: DateTime):
	var next_state = transition_map[current_state]
	var sig = signal_map[next_state]
	var change_time = time_map[next_state]
	var time_diff = change_time.diff_without_days(gameTime)
	

	if in_transition:
		sig.emit()
		update_transition(time_diff, next_state)

	elif time_diff > 0 && time_diff < (transitionTime * 60):
		in_transition = true
		update_transition(time_diff, next_state)
	else:
		color = colour_map[current_state]
	
	if time_diff > 0 && time_diff < (transitionTime * 60):
		in_transition = true
		#update trans

func update_transition(time_diff: int, next_state: DayState):
	var ratio = 1 - (time_diff as float / (transitionTime * 60))
	if ratio > 1:
		current_state = next_state
		in_transition = false
	else:
		color = colour_map[current_state].lerp(colour_map[next_state], ratio)
	


func _on_day_sig() -> void:
	#print("day")
	pass
func _on_night_sig() -> void:
	#print("night")
	pass
func _on_dusk_sig() -> void:
	#print_debug("dusk")
	pass
func _on_dawn_sig() -> void:
	#print_debug("dawn")
	pass
