extends ProgressBar


@export var max_sanity = self.max_value

func _ready() -> void:
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()

func _process(delta: float) -> void:
	Events.current_sanity = value

func _get_current_status() -> void:
	if Events.current_sanity != null:
		value = Events.current_sanity
