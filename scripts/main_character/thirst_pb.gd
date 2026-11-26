extends ProgressBar

@export var fill_speed: float = 10.0

func _ready() -> void:
	if Events.current_thirst == null:
		Events.current_thirst = value
	else:
		value = Events.current_thirst
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()

func _process(delta: float) -> void:
	if Events.current_thirst < 0:
		Events.current_thirst = 0
	if value < max_value:
		Events.current_thirst += fill_speed * delta
		value = Events.current_thirst
	else:
		_on_bar_filled()
		if value == max_value:
			Events.player_thirsty.emit()

func _on_bar_filled():
	pass

#func _unhandled_input(event):
	#if event.is_action_pressed("thirst_down"):
		#value -= 100

func _get_current_status() -> void:
	if Events.current_thirst != null:
		value = Events.current_thirst
