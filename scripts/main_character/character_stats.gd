extends Control

#пока мусор
@export var max_hp = 100
@export var min_hp = 0

@export var max_hunger = 100
@export var min_hunger = 0

@export var max_thirst = 100
@export var min_thirst = 0

@export var max_sanity = 100
@export var min_sanity = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:
	var my_label = $Time
	var hour = DayNightCycle.get_current_hour()
	var minute = DayNightCycle.get_current_minute()
	var day
	if DayNightCycle.is_daytime() == true:
		day = "день"
	else:
		day = "ночь"
	my_label.text = "%02d:%02d %s" % [hour, minute, day]
	
