extends TextureRect

@onready var item_icon = %ItemIcon
@onready var item_quantity = %LabelQuantity
var parent_container = null

func display_item(item):
	if item:
		item_icon.texture = load("res://assets/items/%s" % item.icon)
		item_quantity.text = str(item.quantity) if item.stackable else ""
	else:
		item_icon.texture = null
		item_quantity.text = ""
