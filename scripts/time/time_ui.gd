extends Control

@onready var daysLabel: Label = $DayControl/days
@onready var hoursLabel: Label = $clockBG/ClockControl/hours
@onready var minutesLabel: Label = $clockBG/ClockControl/minutes

func _on_time_system_updated(dateTime: DateTime) -> void:
	update_label(daysLabel, dateTime.days, false)
	update_label(hoursLabel, dateTime.hours)
	update_label(minutesLabel, dateTime.minutes)

func addFormat(label: Label, val: int):
	if val < 10:
		label.text += "0"
	
func update_label(label: Label, val: int, leadingZero: bool = true):
	label.text = ""
	
	if leadingZero:
		addFormat(label, val)
	
	label.text += str(val)
