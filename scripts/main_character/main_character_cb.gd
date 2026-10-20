extends CharacterBody2D


@export var speed = 400
@export var attenuation = 40
@export var inertia = 60

func get_input():
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	velocity = velocity.move_toward(input_direction * speed, attenuation)
	look_at(get_global_mouse_position())

func _physics_process(_delta):
	get_input()
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("movable_objects"):
			collision.get_collider().apply_central_impulse(-collision.get_normal() * inertia)
			
func see_movable_objects():
	pass
