extends ProgressBar

@export var fill_speed: float = 50

var _tired := false #чтобы не кричало каждый тик

func _ready() -> void:
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()

func _process(delta: float) -> void:
	Events.current_tiredness = value
	if value < max_value:
		value += fill_speed * delta
	else:
		_on_bar_filled()
	var is_tired = value >= max_value
	if is_tired and not _tired:
		_tired = true
		Events.player_tired.emit()
	elif not is_tired and _tired:
		_tired = false
		Events.player_rested.emit()

func _on_bar_filled():
	pass

func _unhandled_input(event):
	if event.is_action_pressed("tired_down"):
		value -= 100

func _get_current_status() -> void:
	if Events.current_tiredness != null:
		value = Events.current_tiredness
