extends CharacterBody3D

@export var chase_speed = 3.0

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var chasing = false
var player: CharacterBody3D = null

@onready var mesh = $MeshInstance3D

func _physics_process(delta):
	# Apply gravity
	if not is_on_floor():
		velocity.y -= gravity * delta

	if chasing and player:
		# Move toward the player
		var direction = (player.global_position - global_position)
		direction.y = 0
		direction = direction.normalized()

		velocity.x = direction.x * chase_speed
		velocity.z = direction.z * chase_speed

		# Rotate mesh to face movement direction
		if direction.length() > 0.1:
			mesh.look_at(global_position + direction, Vector3.UP)
	else:
		# Idle - slow to a stop
		velocity.x = move_toward(velocity.x, 0, chase_speed)
		velocity.z = move_toward(velocity.z, 0, chase_speed)

	move_and_slide()

func _on_detection_zone_body_entered(body):
	if body is CharacterBody3D and body.has_method("take_hit"):
		player = body
		chasing = true

func _on_detection_zone_body_exited(body):
	if body == player:
		chasing = false
		player = null

func _on_hit_zone_body_entered(body):
	if body is CharacterBody3D and body.has_method("take_hit"):
		body.take_hit(global_position)
