extends ColorRect

@onready var name_label = $MarginContainer/NameLabel
@onready var description_label = $MarginContainer/NameLabel/DescriptionLabel

func _process(delta):
	position = get_global_mouse_position() - get_parent().global_position + Vector2(0, -size.y - 4)

func display_info(item):
	name_label.text = item.name
	description_label.text = item.description
