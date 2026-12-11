extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $Song.playing == false:
		$Song.play()

	

	if $Player.position.z <= -870:
		get_tree().change_scene_to_file("res://node_2d.tscn")
