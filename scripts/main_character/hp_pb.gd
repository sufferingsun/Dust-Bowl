extends ProgressBar


@export var max_hp = 1000
@export var current_hp = max_hp
@export var death_ui: Control
@export var down_speed: float = 5.0

func _ready() -> void:
	self.max_value = max_hp
	Events.player_starving.connect(_on_player_starving)
	Events.player_thirsty.connect(_on_player_thirsty)
	
func _on_player_starving() -> void:
	current_hp -= down_speed  / 20
	self.value = current_hp

func _on_player_thirsty() -> void:
	current_hp -= down_speed  / 10
	self.value = current_hp

func _process(delta: float) -> void:
	if current_hp <= 0:
		Events.player_died.emit()
	
		
func _unhandled_input(event):
	if event.is_action_pressed("Test_hp"):
		current_hp = 0
