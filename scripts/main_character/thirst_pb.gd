extends ProgressBar

@export var fill_speed: float = 10.0
@export var max_thirst = 1000

func _process(delta: float) -> void:
	self.max_value = max_thirst
	if value < max_value:
		value += fill_speed * delta
	else:
		_on_bar_filled()
		if value == max_thirst:
			Events.player_thirsty.emit()

func _on_bar_filled():
	pass

func _unhandled_input(event):
	if event.is_action_pressed("thirst_down"):
		value -= 100
