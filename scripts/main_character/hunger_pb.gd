extends ProgressBar

@export var fill_speed: float = 8.0

func _ready() -> void:
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()

func _process(delta: float) -> void:
	Events.current_hunger = value
	if value < max_value:
		value += fill_speed * delta
	else:
		_on_bar_filled()
		if value == max_value:
			Events.player_starving.emit()

func _get_current_status() -> void:
	if Events.current_hunger != null:
		value = Events.current_hunger
	print(value)
	print("get")

func _on_bar_filled():
	pass
	
func _unhandled_input(event):
	if event.is_action_pressed("hunger_down"):
		value -= 100
