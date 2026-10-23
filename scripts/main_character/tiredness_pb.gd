extends ProgressBar

@export var fill_speed: float = 50
@export var max_tiredness = 1000

var _tired := false #чтобы не кричало каждый тик

func _process(delta: float) -> void:
	self.max_value = max_tiredness
	if value < max_tiredness:
		value += fill_speed * delta
	else:
		_on_bar_filled()
	var is_tired = value >= max_tiredness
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
