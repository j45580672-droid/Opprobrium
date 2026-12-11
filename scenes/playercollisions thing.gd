extends Node

var wall_col_with_2 = "none"
var wall_col_with = "none"
var restart = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	$"../../Player specific sfx handler/AudioListener2D".make_current()
	$"../../First person hands".play("none")
	$"../../First person right hands2".play("none")
	#$"../../PlayerAnimationPlayer".play("RESET")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$"../../First person hands".play("None")
	$"../../First person right hands2".play("none")
	#if $"../..".wallruning == true:
		#if wall_col_with == "left":
			#$"../../First person hands".play("Left p2")
		#else:
			#$"../../First person hands".play("None")
		#if wall_col_with_2 == "right":
			#$"../../First person right hands2".play("right p2")
		#else:
			#$"../../First person right hands2".play("none")
	#else:
		#pass
	if restart == true and not $"../../PlayerAnimationPlayer".current_animation == ("get bonked"):
		$"../../PlayerAnimationPlayer".play("normal")
		$"../..".forward_speed = 1
		restart == false



func _on_bonked_body_entered(body: Node3D) -> void:
	restart = true
	$"../..".forward_speed = -0.5
	$"../../PlayerAnimationPlayer".play("get bonked")


func _on_left_hand_body_entered(body: Node3D) -> void:
	#wall_col_with = "left"
	pass



func _on_right_hand_body_entered(body: Node3D) -> void:
	#wall_col_with_2 = "right"
	pass

func _on_left_hand_body_exited(body: Node3D) -> void:
	wall_col_with = "none"


func _on_right_hand_body_exited(body: Node3D) -> void:
	wall_col_with_2 = "None"
	pass


func _on_bonked_body_exited(body: Node3D) -> void:
	pass # Replace with function body.
