extends Control


@onready var drag_preview = $DragPreview
@onready var tooltip = $InventoryTooltip
@onready var looting_panel = $LootingContainer
@onready var looting = $LootingContainer/GridContainer

var hovered_slot_index: int = -1
var hovered_slot_node: Control = null

func _ready():
	add_to_group("inventory_handler")
	
	for item_slot in get_tree().get_nodes_in_group("items_slot"):
		if not item_slot.gui_input.is_connected(_on_ItemSlot_gui_input):
			var index = item_slot.get_index()
			item_slot.connect("gui_input", _on_ItemSlot_gui_input.bind(index, item_slot))
			item_slot.connect("mouse_entered", _on_slot_mouse_entered.bind(index, item_slot))
			item_slot.connect("mouse_exited", _on_slot_mouse_exited)

	add_to_group("inventory_handler")

func _on_slot_mouse_entered(index, slot_node):
	hovered_slot_index = index
	hovered_slot_node = slot_node
	show_tooltip(index, slot_node)

func _on_slot_mouse_exited():
	hovered_slot_index = -1
	hide_tooltip()

func _unhandled_input(event):
	if event.is_action_pressed("Inventory"):
		if Events.looking_on_lootable_object == true:
			Events.can_use_ui = !Events.can_use_ui
			Events.can_move = !Events.can_move 
			looting_panel.visible = true
			looting.open_loot(Events.glob_grid_x, Events.glob_grid_y, Events.goods)
		else:
			looting_panel.visible = false
			Events.can_move = true
	# Не даем закрыть инвентарь пока взят предмет
		if visible && drag_preview.dragged_item:
			return
		
		visible = !visible
		hide_tooltip()
		return
	if event.is_action_pressed("Interact") && visible && hovered_slot_index != -1:
		# Предмет нельзя использовать, когда он взят курсором
		if drag_preview.dragged_item:
			return
		var container = hovered_slot_node.parent_container
		var item = container.current_items[hovered_slot_index]
		if !item.is_empty():
			hide_tooltip()
			if container == $InventoryContainer/InventoryMenu:
				Inventory.delete_item(hovered_slot_index)

func _on_ItemSlot_gui_input(event, index, slot_node):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT && event.pressed:
			hide_tooltip()
			drag_item(index, slot_node)
		if event.button_index == MOUSE_BUTTON_RIGHT && event.pressed:
			hide_tooltip()
			split_item(index, slot_node)

func drag_item(index, slot_node):
	var container = slot_node.parent_container
	var items_array = container.current_items
	
	var inventory_item = items_array[index] 
	var dragged_item = drag_preview.dragged_item
	
  # Взять предмет
	if !inventory_item.is_empty() && dragged_item.is_empty():
		drag_preview.dragged_item = inventory_item.duplicate(true)
		items_array[index] = {}
		container.notify_item_changed(index)
  # Бросить предмет
	elif inventory_item.is_empty() && !dragged_item.is_empty():
		items_array[index] = dragged_item
		drag_preview.dragged_item = {}
		container.notify_item_changed(index)
	elif !inventory_item.is_empty() && !dragged_item.is_empty():
		#стакнуть предмет
		if inventory_item.key == dragged_item.key && inventory_item.stackable:
			inventory_item.quantity += dragged_item.quantity
			drag_preview.dragged_item = {}
			container.notify_item_changed(index)
		else:
			# Свапнуть предмет
			items_array[index] = dragged_item
			drag_preview.dragged_item = inventory_item
			container.notify_item_changed(index)

func split_item(index, slot_node):
	var container = slot_node.parent_container
	var items_array = container.current_items
	var inventory_item = items_array[index]
	var dragged_item = drag_preview.dragged_item
	
	if inventory_item.has('quantity'):
		if inventory_item.quantity <= 1:
			return
  
  # Проверяем если предмет стакабл
	if !inventory_item || !inventory_item.stackable: return
	var split_amount = ceil(inventory_item.quantity / 2.0)

	if !dragged_item.is_empty() && inventory_item.key == dragged_item.key:
		dragged_item.quantity += split_amount
		inventory_item.quantity -= split_amount
		container.notify_item_changed(index)
	elif dragged_item.is_empty():
		var item = inventory_item.duplicate(true)
		item.quantity = split_amount
		inventory_item.quantity -= split_amount
		drag_preview.dragged_item = item
		container.notify_item_changed(index)

func show_tooltip(index, slot_node):
	var container = slot_node.parent_container
	var items_array = container.current_items
	var inventory_item = container.current_items[index]
	
	if !inventory_item.is_empty() && drag_preview.dragged_item.is_empty():
		tooltip.display_info(inventory_item)
		tooltip.visible = true
	else:
		tooltip.visible = false

func hide_tooltip():
	tooltip.visible = false
