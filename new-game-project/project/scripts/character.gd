extends CharacterBody2D

@export var speed = 500
var Bullet = preload("res://scene/projectile.tscn")

func get_input():
	# character looks at mouse
	look_at(get_global_mouse_position())
	# basic movement
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed

# sprint
	if Input.is_action_pressed("shift"):
		speed = 800
	else:
		speed = 500
		
	if Input.is_action_just_pressed("Space"):
		shoot()
		
func shoot():
	var b = Bullet.instantiate()
	#b.on_spawn($Muzzle.get_position_delta(), rotation)
	get_tree().root.add_child(b)
	
	
func _physics_process(delta):
	get_input()
	move_and_slide()
