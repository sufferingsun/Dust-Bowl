extends Node
class_name BedsideTableLB

@export var x_for_grid: int = 1
@export var y_for_grid: int = 1
@export var goods: Array
@export var my_id = name

func _ready():
	
	if Events.saved_containers.has(my_id):
		goods = Events.saved_containers[my_id]
	else:
		goods.clear()
		#goods.append(Items.get_item_by_key("bandage"))
		Events.saved_containers[my_id] = goods
	
	Events.player_alive.connect(_on_player_alive)

func _on_player_alive():
	pass
