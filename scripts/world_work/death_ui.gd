extends Control


func _ready() -> void:
	hide()
	Events.player_died.connect(_on_player_died)

func _on_player_died() -> void:
	show()
	get_tree().paused = true

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	Events.player_alive.emit()
	
