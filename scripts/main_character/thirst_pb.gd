extends ProgressBar

@export var fill_speed: float = 8.0
@export var max_thirst = 1000

func _process(delta: float) -> void:
	self.max_value = max_thirst
	if value < max_value:
		value += fill_speed * delta
	else:
		set_process(false)
		_on_bar_filled()

func _on_bar_filled():
	print("Жажда заполнилась")
