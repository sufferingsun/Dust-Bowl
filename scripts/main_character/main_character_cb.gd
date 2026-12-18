extends CharacterBody2D


@export var base_speed = 400
@export var tired_speed = 200 
@export var attenuation = 40
@export var inertia = 30
@onready var raycast_2d: RayCast2D = $RayCast2D
var speed: float = base_speed

func _ready() -> void:
	Events.can_move = true
	Events.player_tired.connect(_on_player_tired)
	Events.player_rested.connect(_on_player_rested)

func get_input():
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	if Events.can_move == true:
		velocity = velocity.move_toward(input_direction * speed, attenuation)
		look_at(get_global_mouse_position())
	else:
		velocity = velocity.move_toward(input_direction * 0, attenuation)
	
func _on_player_tired() -> void:
	speed = tired_speed

func _on_player_rested() -> void:
	speed = base_speed

func _physics_process(_delta):
	if raycast_2d.get_collider() != null && raycast_2d.get_collider().is_in_group("inventory_objects"):
		var hit_object = raycast_2d.get_collider()
		Events.last_seen_lootable_object = hit_object.get_node("Sprite2D")
		Events.last_seen_lootable_object.show()
		Events.looking_on_lootable_object = true
		Events.glob_grid_x = hit_object.x_for_grid
		Events.glob_grid_y = hit_object.y_for_grid
		Events.goods = hit_object.goods
	else:
		Events.looking_on_lootable_object = false
		if Events.last_seen_lootable_object != null:
			Events.last_seen_lootable_object.hide()
	
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("movable_objects") && Input.is_anything_pressed() == true:
			collision.get_collider().apply_central_impulse(-collision.get_normal() * inertia)
	get_input()
	move_and_slide()
			
func see_movable_objects():
	pass


func _on_dust_storm_body_entered(body: Node2D) -> void:
	Events.player_on_safe_zone = true


func _on_dust_storm_body_exited(body: Node2D) -> void:
	Events.player_on_safe_zone = false
