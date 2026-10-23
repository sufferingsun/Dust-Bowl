extends ProgressBar

@export var fill_speed: float = 8.0
@export var max_hunger = 1000

func _process(delta: float) -> void:
	self.max_value = max_hunger
	if value < max_value:
		value += fill_speed * delta
	else:
		_on_bar_filled()
	if value == max_hunger:
		Events.player_starving.emit()

func _on_bar_filled():
	pass
	
func _unhandled_input(event):
	if event.is_action_pressed("hunger_down"):
		value -= 100
