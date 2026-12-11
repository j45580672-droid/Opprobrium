extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y -= 0.3
	#if Input.is_anything_pressed():
		#position.y -= 1.9
	#print(position.y)

	#if position.y <= -3920:
		#get_tree().change_scene_to_file("res://scenes/spaceship.tscn")

#-3060.5419921875
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


	if Input.is_action_just_pressed("right click mouse"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
