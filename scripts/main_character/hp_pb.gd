extends ProgressBar



@export var current_hp = self.max_value
@export var death_ui: Control
@export var down_speed: float = 5.0

func _ready() -> void:
	Events.player_starving.connect(_on_player_starving)
	Events.player_thirsty.connect(_on_player_thirsty)
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()
	
func _on_player_starving() -> void:
	current_hp -= down_speed  / 20
	self.value = current_hp

func _on_player_thirsty() -> void:
	current_hp -= down_speed  / 10
	self.value = current_hp

func _get_current_status() -> void:
	if Events.current_hp != null:
		value = Events.current_hp

func _process(delta: float) -> void:
	Events.current_hp = value
	if current_hp <= 0:
		Events.player_died.emit()
	
		
func _unhandled_input(event):
	if event.is_action_pressed("Test_hp"):
		current_hp = 0
