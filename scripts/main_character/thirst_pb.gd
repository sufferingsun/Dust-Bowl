extends ProgressBar

@export var fill_speed: float = 10.0

func _ready() -> void:
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()

func _process(delta: float) -> void:
	Events.current_thirst = value
	if value < max_value:
		value += fill_speed * delta
	else:
		_on_bar_filled()
		if value == max_value:
			Events.player_thirsty.emit()

func _on_bar_filled():
	pass

func _unhandled_input(event):
	if event.is_action_pressed("thirst_down"):
		value -= 100

func _get_current_status() -> void:
	if Events.current_thirst != null:
		value = Events.current_thirst
