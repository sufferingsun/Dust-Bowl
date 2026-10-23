extends CharacterBody2D


@export var base_speed = 400
@export var tired_speed = 200 
@export var attenuation = 40
@export var inertia = 60

var speed: float = base_speed

func _ready() -> void:
	Events.player_tired.connect(_on_player_tired)
	Events.player_rested.connect(_on_player_rested)

func get_input():
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	velocity = velocity.move_toward(input_direction * speed, attenuation)
	look_at(get_global_mouse_position())
	
func _on_player_tired() -> void:
	speed = tired_speed

func _on_player_rested() -> void:
	speed = base_speed

func _physics_process(_delta):
	get_input()
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("movable_objects"):
			collision.get_collider().apply_central_impulse(-collision.get_normal() * inertia)
			
func see_movable_objects():
	pass
