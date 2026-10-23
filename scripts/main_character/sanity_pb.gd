extends ProgressBar


@export var max_sanity = 100

func _ready() -> void:
	var value = max_sanity
	self.max_value = max_sanity
