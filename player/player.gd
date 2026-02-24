extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
@onready var motor: Node3D = $pivot/motor


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_pressed("jump"):
		velocity.y = lerp(velocity.y, JUMP_VELOCITY, delta * 5)

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "ui_up", "right")
	var direction := (transform.basis * Vector3(0, 0, input_dir.x)).normalized()
	if direction:
		velocity.x = lerp(velocity.x, direction.x * SPEED, delta * 10)
		velocity.z = lerp(velocity.z, direction.z * SPEED, delta * 10)
		if direction.z>0:
			motor.rotation.x = lerp(motor.rotation.x, deg_to_rad(45.0), delta * 10)
			pass
		else:
			motor.rotation.x = lerp(motor.rotation.x, -deg_to_rad(45.0), delta * 10)
			pass
	else:
		velocity.x = lerp(velocity.x, 0.0, delta * 10)
		velocity.z = lerp(velocity.z, 0.0, delta * 10)
		motor.rotation.x = lerp(motor.rotation.x, 0.0, delta * 10)

	move_and_slide()
