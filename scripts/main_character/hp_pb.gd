extends ProgressBar


@export var max_hp = 100

func _ready() -> void:
	var current_hp = max_hp
	self.max_value = max_hp


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
