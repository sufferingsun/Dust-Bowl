extends ContainerSlot

func _ready():
  display_item_slot(Inventory.cols, Inventory.rows, Inventory.items)
  position = (get_viewport_rect().size - size) / 2
