extends ProgressBar

@export var fill_speed: float = 7.0

@export var max_tiredness = 1000

func _process(delta: float) -> void:
	self.max_value = max_tiredness
	if value < max_tiredness:
		value += fill_speed * delta
	else:
		set_process(false)
		_on_bar_filled()
		

func _on_bar_filled():
	print("Усталость заполнилась")
