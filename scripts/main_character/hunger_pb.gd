extends ProgressBar

@export var fill_speed: float = 14.2

func _ready() -> void:
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()

func _process(delta: float) -> void:
	if Events.current_hunger == null:
		Events.current_hunger = value
	else:
		value = Events.current_hunger
	if Events.current_hunger < 0:
		Events.current_hunger = 0
	if value < max_value:
		Events.current_hunger += fill_speed * delta
		value = Events.current_hunger
	else:
		_on_bar_filled()
		if value >= max_value:
			Events.player_starving.emit()

func _get_current_status() -> void:
	if Events.current_hunger != null:
		value = Events.current_hunger

func _on_bar_filled():
	pass
	
#func _unhandled_input(event):
	#if event.is_action_pressed("hunger_down"):
		#value -= 100
