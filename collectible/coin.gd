extends Area3D

@export var spin_speed = 3.0
@export var bob_speed = 2.0
@export var bob_height = 0.2

var _start_y: float
var _time: float = 0.0

@onready var mesh = $MeshInstance3D

func _ready():
	_start_y = position.y
	body_entered.connect(_on_body_entered)

func _process(delta):
	# Spin the coin
	rotation.y += spin_speed * delta

	# Bobbing up and down
	_time += delta
	position.y = _start_y + sin(_time * bob_speed) * bob_height

func _on_body_entered(body):
	if body.has_method("add_score"):
		body.add_score(1)
		queue_free()
