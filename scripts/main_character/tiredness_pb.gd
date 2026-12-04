extends ProgressBar

@export var fill_speed: float = 50

var _tired := false #чтобы не кричало каждый тик

func _ready() -> void:
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()

func _process(delta: float) -> void:
	if Events.current_tiredness == null:
		Events.current_tiredness = value
	else:
		value = Events.current_tiredness
	if Events.current_tiredness < 0:
		Events.current_tiredness = 0
	if value < max_value:
		Events.current_tiredness += fill_speed * delta
		value = Events.current_tiredness
		Events.player_rested.emit()
	else:
		_on_bar_filled()
		if value == max_value:
			Events.player_tired.emit()

func _on_bar_filled():
	pass

#func _unhandled_input(event):
	#if event.is_action_pressed("tired_down"):
		#value -= 100

func _get_current_status() -> void:
	if Events.current_tiredness != null:
		value = Events.current_tiredness
