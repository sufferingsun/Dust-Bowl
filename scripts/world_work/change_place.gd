extends Area2D


@export_file("*.tscn") var next_place

func _on_body_entered(_body: Node2D) -> void:
	get_tree().call_deferred("change_scene_to_file", next_place)
	Events.scene_changed.emit()
