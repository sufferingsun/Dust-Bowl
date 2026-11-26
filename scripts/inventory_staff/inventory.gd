extends Node

signal items_changed(indexes)

var cols: int = 6
var rows: int = 1
var slots: int = cols * rows
var items: Array = []

func _ready():
	for i in range(slots):
		items.append({})
	items[0] = Items.get_item_by_key("rotten food")
	items[1] = Items.get_item_by_key("rotten food")
	items[2] = Items.get_item_by_key("rotten food")
	items[3] = Items.get_item_by_key("sleeping pill")
	items[4] = Items.get_item_by_key("water")
	Events.player_alive.connect(_on_player_alive)

func _on_player_alive():
	for i in range(items.size()):
		items[i] = {}
	items[0] = Items.get_item_by_key("rotten food")
	items[1] = Items.get_item_by_key("rotten food")
	items[2] = Items.get_item_by_key("rotten food")
	items[3] = Items.get_item_by_key("sleeping pill")
	items[4] = Items.get_item_by_key("water")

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
	print("--- Использование предмета ---")
	print("Индекс: ", index)
	print("Слот до: ", items[index])
	
	if items[index].is_empty():
		print("Слот ПУСТ! Выход.")
		return
	
	print("Статы ДО: HP=", Events.current_hp, " Жажда=", Events.current_thirst)
	
	Events.current_hp += items[index].hp * items[index].quantity
	Events.current_hunger += items[index].hunger * items[index].quantity
	Events.current_thirst += items[index].thirst * items[index].quantity
	Events.current_tiredness += items[index].tiredness * items[index].quantity
	Events.current_sanity += items[index].sanity * items[index].quantity
	
	print("Статы ПОСЛЕ: HP=", Events.current_hp, " Жажда=", Events.current_thirst)
	items[index] = {}
	items_changed.emit([index])
