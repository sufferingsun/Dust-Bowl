extends Control

func _ready() -> void:
	hide()


func _process(delta: float) -> void:
	if Events.current_hp <= 500:
		show()
		$Sprite2D.show()
	else:
		hide()
		$Sprite2D.hide()
