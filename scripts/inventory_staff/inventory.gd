extends Node

signal items_changed(indexes)

var cols: int = 6
var rows: int = 1
var slots: int = cols * rows
var items: Array = []

func _ready():
	for i in range(slots):
		items.append({})
	items[0] = JsonRead.get_item_by_key("rotten food")
	items[1] = JsonRead.get_item_by_key("rotten food")
	items[2] = JsonRead.get_item_by_key("rotten food")
	items[3] = JsonRead.get_item_by_key("sleeping pill")
	items[4] = JsonRead.get_item_by_key("water")
	Events.player_alive.connect(_on_player_alive)

func _on_player_alive():
	for i in range(items.size()):
		items[i] = {}
	items[0] = JsonRead.get_item_by_key("rotten food")
	items[1] = JsonRead.get_item_by_key("rotten food")
	items[2] = JsonRead.get_item_by_key("rotten food")
	items[3] = JsonRead.get_item_by_key("sleeping pill")
	items[4] = JsonRead.get_item_by_key("water")

func set_item(index, item):
	var previos_item = items[index]
	items[index] = item
	items_changed.emit([index])
	return previos_item

func remove_item(index):
	var previos_item = items[index].duplicate()
	items[index].clear()
	items_changed.emit([index])
	return previos_item

func set_item_quantity(index, amount):
	items[index].quantity += amount
	if items[index].quantity <= 0:
		remove_item(index)
	else:
		items_changed.emit([index])

func delete_item(index):
	Events.current_hp += items[index].hp
	Events.current_hunger += items[index].hunger
	Events.current_thirst += items[index].thirst
	Events.current_tiredness += items[index].tiredness
	Events.current_sanity += items[index].sanity
	items[index] = {}
	items_changed.emit([index])
