extends ProgressBar

@export var death_ui: Control
@export var down_speed: float = 5.0

func _ready() -> void:
	Events.player_starving.connect(_on_player_starving)
	Events.player_thirsty.connect(_on_player_thirsty)
	Events.scene_changed.connect(_get_current_status)
	_get_current_status()
	
func _on_player_starving() -> void:
	Events.current_hp -= down_speed  / 20
	self.value = Events.current_hp

func _on_player_thirsty() -> void:
	Events.current_hp -= down_speed  / 10
	self.value = Events.current_hp

func _get_current_status() -> void:
	if Events.current_hp != null:
		value = Events.current_hp

func _process(delta: float) -> void:
	#if Events.current_time >= 18 && Events.current_time <= 24:
	if Events.player_on_safe_zone == false:
		Events.current_hp -= down_speed  / 5
		self.value = Events.current_hp
	if Events.current_hp == null:
		Events.current_hp = value
	else:
		value = Events.current_hp
	if value <= 0:
		Events.player_died.emit()
	
		
#func _unhandled_input(event):
	#if event.is_action_pressed("Test_hp"):
		#Events.current_hp = 0
