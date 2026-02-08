extends CharacterBody3D

@export var speed = 5.0
@export var jump_velocity = 4.5
@export var knockback_force = 8.0

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var score = 0
var _invincible = false
var _invincible_timer = 0.0
var _flash_timer = 0.0

@onready var mesh = $MeshInstance3D
@onready var camera_pivot = $CameraPivot

func _physics_process(delta):
	# Add gravity
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Handle jump (Space bar)
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Get movement input (WASD or arrow keys)
	var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction = Vector3(input_dir.x, 0, input_dir.y).normalized()

	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
		# Rotate only the mesh to face movement direction (not the whole body)
		mesh.look_at(global_position + direction, Vector3.UP)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()

	# Invincibility countdown and flashing
	if _invincible:
		_invincible_timer -= delta
		_flash_timer -= delta
		if _flash_timer <= 0:
			mesh.visible = not mesh.visible
			_flash_timer = 0.1
		if _invincible_timer <= 0:
			_invincible = false
			mesh.visible = true

func add_score(amount: int):
	score += amount
	var hud = get_node_or_null("/root/Main/HUD")
	if hud:
		hud.update_score(score)

func take_hit(knockback_source: Vector3):
	if _invincible:
		return

	# Calculate knockback direction (away from enemy)
	var knockback_dir = (global_position - knockback_source)
	knockback_dir.y = 0
	knockback_dir = knockback_dir.normalized()

	# Apply knockback velocity
	velocity.x = knockback_dir.x * knockback_force
	velocity.z = knockback_dir.z * knockback_force
	velocity.y = jump_velocity * 0.6

	# Lose 3 coins
	score = max(0, score - 3)
	var hud = get_node_or_null("/root/Main/HUD")
	if hud:
		hud.update_score(score)

	# Start invincibility
	_invincible = true
	_invincible_timer = 1.5
	_flash_timer = 0.1
