extends ProgressBar

@export var fill_speed: float = 5.0
@export var max_hunger = 1000

func _process(delta: float) -> void:
	self.max_value = max_hunger
	if value < max_value:
		value += fill_speed * delta
	else:
		set_process(false)
		_on_bar_filled()

func _on_bar_filled():
	print("Голод заполнился")
