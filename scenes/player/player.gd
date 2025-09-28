extends CharacterBody3D


const SPEED:int = 200
const ACCELERATION:int = 6
const DECELERATION:int = 10
const GRAVITY:float = 9.8
const MOUSE_SENS:int = 2


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			rotate_y(-event.relative.x * MOUSE_SENS * 0.001)
			$Camera3D.rotate_x(-event.relative.y * MOUSE_SENS * 0.001)
			$Camera3D.rotation.x = clamp($Camera3D.rotation.x, deg_to_rad(-90), deg_to_rad(90))

var picked_up:RigidBody3D

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta

	var input_dir:Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction:Vector3 = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = lerp(velocity.x, direction.x * SPEED * delta, ACCELERATION * delta)
		velocity.z = lerp(velocity.z, direction.z * SPEED * delta, DECELERATION * delta)
		$AnimationPlayer.play("bob")
	else:
		velocity.x = lerp(velocity.x, 0.0, DECELERATION * delta)
		velocity.z = lerp(velocity.z, 0.0, DECELERATION * delta)
		$AnimationPlayer.stop()
		$Camera3D.position = lerp($Camera3D.position, Vector3(0.0, 0.75, 0.0), 0.01 * delta)

	move_and_slide()
	
