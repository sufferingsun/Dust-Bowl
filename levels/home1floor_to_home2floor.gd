extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacterCB":
		Scenemanager.ChangeScene.call_deferred(Scenemanager.HOMESECONDFLOOR, 690, 745)
