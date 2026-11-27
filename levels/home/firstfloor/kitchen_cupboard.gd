extends Node
class_name KitchenWardrobe

@export var x_for_grid: int = 4
@export var y_for_grid: int = 2
@export var goods: Array

func _ready():
	var my_id = name
	
	if Events.saved_containers.has(my_id):
		goods = Events.saved_containers[my_id]
	else:
		goods.clear()
		goods.append(Items.get_item_by_key("water"))
		goods.append(Items.get_item_by_key("water"))
		goods.append(Items.get_item_by_key("water"))
		goods.append(Items.get_item_by_key("dirty water"))
		goods.append(Items.get_item_by_key("dirty water"))
		Events.saved_containers[my_id] = goods
