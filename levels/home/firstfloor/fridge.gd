extends Node
class_name Fridge

@export var x_for_grid: int = 3
@export var y_for_grid: int = 3
@export var goods: Array

func _ready():
	var my_id = name
	
	if Events.saved_containers.has(my_id):
		goods = Events.saved_containers[my_id]
	else:
		goods.clear()
		goods.append(Items.get_item_by_key("milk"))
		goods.append(Items.get_item_by_key("raw meat"))
		goods.append(Items.get_item_by_key("cooked meat"))
		goods.append(Items.get_item_by_key("good meal"))
		Events.saved_containers[my_id] = goods
