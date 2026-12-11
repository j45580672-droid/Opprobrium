extends CharacterBody3D

@export var jetpackspeed = 0.2
@export var sensitivity = 0.001

var rotation_input := Vector3.ZERO
var touched_floor = false

var rotation_offset = 0
var rotation_offset_v = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#gravity_scale = 0
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input := Vector3.ZERO
	input.z = Input.get_axis("backward", "Forward")
	input.x = Input.get_axis("left", "right")
	if Input.is_action_pressed("up"):
		input.y = jetpackspeed
	if Input.is_action_pressed("down"):
		input.y = -jetpackspeed


	if Input.is_action_pressed("rotate left"):
		rotation_offset += 0.001

	if Input.is_action_pressed("rotate right"):
		rotation_offset -= 0.0001

	rotation_offset *= 0.9


	var cam_basis = $Camera3D.global_transform.basis

	var directioon = (
	 cam_basis.x * input.x +
	-cam_basis.z * input.z +rotation_input * 5.0 + 
	cam_basis.y * input.y)

	#apply_central_force(directioon * 1200.0 * delta)

	#if not Input.is_action_pressed("down") and not Input.is_action_pressed("up"):
		#gravity_scale = 0

	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _magnet_boots_() -> void:
	if $RayCast3D.is_colliding():
		touched_floor = true
	#else:
		#lock_rotation = false

func _input(event):
	rotation.z += rotation_offset
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x * sensitivity
		rotation.x -= event.relative.y * sensitivity
#Cool spiny rotatamatron
