extends Control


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
	
