extends RigidBody3D

@export var jetpackspeed = 0.3
@export var sensitivity = 0.001
@export var move_speed = 8.0
@export var acceleration = 8.0
@export var forward_speed = 1

var collisons = 0
var wallruning = false
var collison = 0
var rotation_input := Vector3.ZERO
var touched_floor = false

var rotation_offset = Vector3.ZERO
var rotation_offset_accelleration = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lock_rotation = true
	gravity_scale = 0
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	contact_monitor = true
	max_contacts_reported = 20
	forward_speed = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var input := Vector3.ZERO
	input.z = forward_speed
	input.x = Input.get_axis("left", "right")
	if Input.is_action_pressed("up"):
		input.y = jetpackspeed
	if Input.is_action_pressed("down"):
		input.y = -jetpackspeed

	#print(position)

	if Input.is_action_pressed("rotate left"):
		rotation_offset_accelleration += 0.5 * delta

	if Input.is_action_pressed("rotate right"):
		rotation_offset_accelleration -= 0.5 * delta

	rotation_offset.z += rotation_offset_accelleration
	rotation.z += rotation_offset_accelleration
	rotation_offset_accelleration = 0
	rotation_offset.z *= 0.99

	var cam_basis = $Camera3D.global_transform.basis

#Bounce off walls.

	if collison <= 0.001:
		if not rotation.y == 0:
			collison = 5
			lock_rotation = true
	else:
		collison -= 0.01

	if wallruning == false:
		$"Player specific sfx handler/Walldown".stop()
	if wallruning == true:
		$"Player specific sfx handler/Walldown".play()


	var directioon = (
	 cam_basis.x * input.x +
	(-cam_basis.z + rotation_offset) * input.z +
	cam_basis.y * input.y)

	#cam_basis.z += rotation_offset

	apply_central_force(directioon * 20.0)

	if not Input.is_action_pressed("down") and not Input.is_action_pressed("up"):
		gravity_scale = 0

	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	if Input.is_action_just_pressed("right click mouse"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)



func _on_body_entered(body: Node) -> void:
	#print(get_collision_point())
	wallruning = true


func _on_body_exited(body: Node) -> void:
	wallruning = false


func _on_bonked_body_exited(body: Node3D) -> void:
	pass # Replace with function body.
