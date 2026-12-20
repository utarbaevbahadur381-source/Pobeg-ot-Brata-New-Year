extends CharacterBody3D

var speed := 5.0
var active := false
var touch_move := Vector2.ZERO
var camera_pivot: Node3D
var camera: Camera3D
var gravity := 18.0

func _ready():
	var shape = CollisionShape3D.new()
	var capsule = CapsuleShape3D.new()
	capsule.radius = 0.38
	capsule.height = 1.7
	shape.shape = capsule
	shape.position.y = 0.85
	add_child(shape)

	camera_pivot = Node3D.new()
	camera_pivot.position.y = 1.55
	add_child(camera_pivot)

	camera = Camera3D.new()
	camera.current = true
	camera_pivot.add_child(camera)

	var body_mesh = MeshInstance3D.new()
	var cap = CapsuleMesh.new()
	cap.radius = 0.35
	cap.height = 1.5
	body_mesh.mesh = cap
	body_mesh.position.y = 0.8
	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color(0.15,0.38,0.75)
	body_mesh.material_override = mat
	add_child(body_mesh)

func set_touch_move(v: Vector2):
	touch_move = v

func _physics_process(delta):
	if not active:
		velocity = Vector3.ZERO
		return

	var input_dir = Vector2.ZERO
	input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_dir.y = Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")

	if touch_move != Vector2.ZERO:
		input_dir = touch_move

	var dir = (transform.basis * Vector3(input_dir.x,0,input_dir.y)).normalized()
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed

	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0

	move_and_slide()

	if global_position.distance_to(Vector3(2,0,10.2)) < 1.8:
		get_parent().try_exit()