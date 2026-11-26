extends CanvasLayer


const HOMEFIRSTFLOOR = preload("res://levels/home/firstfloor/first_flor_home_n2d.tscn")
const HOMESECONDFLOOR = preload("res://levels/home/secondfloor/second_flor_home_n2d.tscn")

func ChangeScene(scene_path, x, y):
	#get_tree().change_scene_to_file.call_deferred(scene_path)
	var scene = scene_path.instantiate()
	get_tree().get_root().get_child(5).queue_free()
	get_tree().get_root().add_child(scene)
	scene.get_node("MainCharacterCB").position = Vector2(x,y)
