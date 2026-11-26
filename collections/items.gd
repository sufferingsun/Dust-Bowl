extends Node
class_name ItemsDB

var items_data: Dictionary ={
  "rotten food": {
	"name": "Гниль",
	"description": "Когда-то оно было съедобным. По крайней мере вам так кажется",
	"icon": "item_thing.png",
	"stackable": true,
	"quantity": 1,
	"hp": -500,
	"hunger": 0,
	"thirst": 0,
	"tiredness": 0,
	"sanity": 0
  },
  "sleeping pill": {
	"name": "Снотворное",
	"description": "Использовать, когда голова окончательно откажется ложиться спать",
	"icon": "item_thing.png",
	"stackable": true,
	"quantity": 1,
	"hp": 0,
	"hunger": 1000,
	"thirst": 0,
	"tiredness": 0,
	"sanity": 0
  },
  "water": {
	"name": "Вода",
	"description": "Прохладная, освежающая. Люди умирают без этой штуки",
	"icon": "item_thing.png",
	"stackable": true,
	"quantity": 1,
	"hp": 0,
	"hunger": 0,
	"thirst": -500,
	"tiredness": 0,
	"sanity": 0
  }
}

func get_item_by_key(key):
	if items_data.has(key):
		var item = items_data[key].duplicate(true)
		item["key"] = key 
		return item
	else:
		printerr("Item doesn't exist: ", key)
		return {}
