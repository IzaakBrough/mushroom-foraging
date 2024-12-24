class_name DateTime extends Resource

var deltaTime: float = 0
@export_range(0,59) var seconds: int = 0
@export_range(0,59) var minutes: int = 0
@export_range(0,23) var hours: int = 0
@export var days: int = 0

var time_gone: float = 0

func increase_by_sec(ticks_pr_sec):
	deltaTime += 1
	deltaTime = deltaTime * ticks_pr_sec
	time_gone += deltaTime
	
	seconds += deltaTime
	minutes += seconds / 60
	hours += minutes / 60
	days += hours / 24
	#
	seconds = seconds % 60
	minutes = minutes % 60
	hours = hours % 24
	
	deltaTime = 0
	#print_debug(time_gone)

func diff_without_days(otherTime: DateTime):
	var diffHours = hours - otherTime.hours
	var diffMinutes = minutes - otherTime.minutes + diffHours * 60
	var diffSeconds = seconds - otherTime.seconds + diffMinutes * 60
	
	return(diffSeconds)
