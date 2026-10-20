extends ProgressBar


@export var max_sanity = 100

func _ready() -> void:
	var current_hp = max_sanity
	self.max_value = max_sanity


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
