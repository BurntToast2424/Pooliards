extends RigidBody3D

var move_speed = 1
var rotate_speed = 1

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 10

func _process(delta: float) -> void:
	#WASDEQ
	if not freeze:
		if Input.is_action_pressed("move_forward"):
			global_translate(Vector3(0, 0, move_speed * delta))
		if Input.is_action_pressed("move_back"):
			global_translate(Vector3(0, 0, -move_speed * delta))
		if Input.is_action_pressed("move_left"):
			global_translate(Vector3(move_speed * delta, 0 ,0))
		if Input.is_action_pressed("move_right"):
			global_translate(Vector3(-move_speed * delta, 0 ,0))
	if Input.is_action_pressed("rotate_left"):
		rotate_y(rotate_speed * delta)
	if Input.is_action_pressed("rotate_right"):
		rotate_y(-rotate_speed * delta)
	
	# Spacebar to shoot it forward
	if Input.is_action_pressed("shoot") and not freeze:
		apply_force(Vector3(0, 0, 100))
	
	# Check if hit cue ball
	for body in get_colliding_bodies():
		if body.name == "CueBall":
			freeze = true

# Save
func _input(event):
	if event.is_action_pressed("save"):
		save_game_state()
		print("See? I did it.")

func save_game_state():
	var balls = get_tree().get_nodes_in_group("AllBalls")
	SaveGame.save_balls(balls)
