extends GridContainer
class_name ContainerSlot

var ItemSlot = load("res://scripts/inventory_staff/items_slot.tscn")
var slots: int = 0
var current_items: Array = []

func display_item_slot(cols: int, rows: int, items_source: Array):
	for child in get_children():
		child.queue_free()
		
	columns = cols
	slots = cols * rows
	current_items = items_source
	
	while current_items.size() < slots:
		current_items.append({})
	
	for index in range(slots):
		var item_slot = ItemSlot.instantiate()
		add_child(item_slot)
		item_slot.parent_container = self
		item_slot.display_item(current_items[index])
		
		item_slot.add_to_group("items_slot")
		
		var handler = get_tree().get_first_node_in_group("inventory_handler")
		print("Ищу обработчик... Нашел: ", handler)
		if handler:
			item_slot.connect("gui_input", handler._on_ItemSlot_gui_input.bind(index, item_slot))
			item_slot.connect("mouse_entered", handler._on_slot_mouse_entered.bind(index, item_slot))
			item_slot.connect("mouse_exited", handler._on_slot_mouse_exited)
	
	if items_source == Inventory.items:
		if not Inventory.items_changed.is_connected(_on_Inventory_items_changed):
			Inventory.items_changed.connect(_on_Inventory_items_changed)
		
func notify_item_changed(index):
	if index < get_child_count():
		var item_slot = get_child(index)
		item_slot.display_item(current_items[index])

func _on_Inventory_items_changed(indexes):
	for index in indexes:
		if index < slots and index < current_items.size():
			get_child(index).display_item(current_items[index])
