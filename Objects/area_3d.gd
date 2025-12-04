extends Area3D

var cue_ball_start_pos: Vector3
var cue_ball_node: Node3D

func _ready():
	# Get cue ball
	var cue_balls = get_tree().get_nodes_in_group("CueBall")
	if cue_balls.size() > 0:
		cue_ball_node = cue_balls[0]
		cue_ball_start_pos = cue_ball_node.global_transform.origin
	else:
		push_warning("Cue Balln't.")
		
	# Double check. Are you sure you're monitoring the area3Ds?
	monitorable = true
	monitoring = true

func _on_body_entered(body: Node3D) -> void:
	# remove numbered balls
	if body.is_in_group("OtherBalls"):
		body.queue_free()
		print(body.name, " has been removed.")
	
	# reset your cue ball
	elif body.is_in_group("CueBall"):
		cue_ball_node.global_transform.origin = cue_ball_start_pos
		cue_ball_node.linear_velocity = Vector3(0, 0, 0)
		cue_ball_node.angular_velocity = Vector3(0, 0, 0)
		print("No, you're supposed to hit the other balls into those. Here, have it back.")
