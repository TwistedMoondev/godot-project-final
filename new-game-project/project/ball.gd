extends CharacterBody2D

# Export speed to be adjustable in the Inspector
@export var speed: float = 500


#func _ready():
	# Connect the screen_exited signal for automatic removal
	#$VisibleOnScreenNotifier2D.screen_exited.connect(on_screen_exited)

func _physics_process(delta):
	# Move the projectile based on velocity
	global_position += velocity * delta

# Function to set the projectile's direction when it's spawned
func set_direction(dir: Vector2):
	velocity = dir * speed
	# Optional: rotate the sprite to face the direction of travel
	look_at(global_position + velocity)

# Function called when the projectile leaves the screen
func on_screen_exited():
	queue_free() # Removes the projectile from the scene tree
