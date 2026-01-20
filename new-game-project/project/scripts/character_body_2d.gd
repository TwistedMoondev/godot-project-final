extends CharacterBody2D

@export var speed = 0

#func on_spawn(pos, direction):
#	get_position_delta()
#	Vector2(pos).rotated(direction)

func get_input():

	if Input.is_action_pressed("Space"):
		look_at(get_global_mouse_position())
		speed = 1500
		velocity = transform.x * speed
	#elif Input.is_action_pressed("Space"):
	#	speed = 1500
	#	velocity = transform.x * speed
	else:
		speed = 100
		velocity = transform.x * speed

		
	

func _physics_process(delta):
	get_input()
	move_and_slide()
