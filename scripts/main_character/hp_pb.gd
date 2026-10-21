extends ProgressBar


@export var max_hp = 100
@export var current_hp = max_hp

func _ready() -> void:
	self.max_value = max_hp

func _process(delta: float) -> void:
	if current_hp == 0:
		get_tree().reload_current_scene()
		
func _unhandled_input(event):
	if event.is_action_pressed("Test_hp"):
		current_hp = 0
