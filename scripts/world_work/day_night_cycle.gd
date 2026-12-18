extends CanvasModulate


@export var hours_per_daytime: int = 12
@export var hours_per_nighttime: int = 12

@export var seconds_per_hour: float = 10.0
@export var starting_hour: int = 6

@export var day_color: Color = Color(1, 1, 1)
@export var night_color: Color = Color(0.1, 0.1, 0.2)

@export var total_days: int = 0

var time_in_hours: float = 0.0
var total_day_length: float = 0.0
var total_hours: float = 0.0

func _ready():
	total_day_length = hours_per_daytime + hours_per_nighttime
	time_in_hours = fmod(starting_hour, total_day_length)
	total_hours = starting_hour
	Events.player_alive.connect(_on_player_alive)

func _on_player_alive() -> void:
	time_in_hours = starting_hour
	total_hours = starting_hour
	#возможно временное решение. Проблема: когда рестартим после смерти штуки не возобнавляются

func _process(delta: float) -> void:
	time_in_hours += delta / seconds_per_hour
	time_in_hours = fmod(time_in_hours, total_day_length)
	
	total_hours += delta / seconds_per_hour
	Events.current_time = time_in_hours
	total_days = total_hours / total_day_length
	if total_days == 1:
		Events.player_won.emit()
	
	var blend_factor: float = 0.0
	if time_in_hours >= 7.0 and time_in_hours < 18.0:
		blend_factor = 1.0
	elif time_in_hours >= 18.0 and time_in_hours < 20.0:
		var t = (time_in_hours - 18.0) / 2.0
		blend_factor = pow(1.0 - t, 2.0) 
	elif time_in_hours >= 5.0 and time_in_hours < 7.0:
		var t = (time_in_hours - 5.0) / 2.0
		blend_factor = pow(t, 2.0)
	else:
		blend_factor = 0.0
		
	color = night_color.lerp(day_color, blend_factor)
	
func get_current_hour() -> int:
	return int(time_in_hours)
	
func get_current_minute() -> int:
	return int((time_in_hours - int(time_in_hours)) * 60)
	
func is_daytime() -> bool:
	return time_in_hours < hours_per_daytime
