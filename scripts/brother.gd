extends CharacterBody3D

var active := false
var speed := 3.0
var target: Node3D
var gravity := 18.0

func _ready():
	var shape = CollisionShape3D.new()
	var capsule = CapsuleShape3D.new()
	capsule.radius = 0.48
	capsule.height = 1.9
	shape.shape = capsule
	shape.position.y = 0.95
	add_child(shape)

	var torso = MeshInstance3D.new()
	var mesh = CapsuleMesh.new()
	mesh.radius = 0.46
	mesh.height = 1.8
	torso.mesh = mesh
	torso.position.y = 0.9
	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color(0.55,0.06,0.06)
	torso.material_override = mat
	add_child(torso)

func _physics_process(delta):
	if not active:
		return

	if target == null:
		target = get_parent().get_node_or_null("Игрок")

	if target == null:
		return

	var distance = global_position.distance_to(target.global_position)
	var desired = Vector3.ZERO

	if distance < 11.0:
		desired = target.global_position - global_position
		desired.y = 0
		desired = desired.normalized()
		speed = 4.1
	else:
		desired = Vector3.ZERO
		speed = 2.0

	velocity.x = desired.x * speed
	velocity.z = desired.z * speed

	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0

	move_and_slide()

	if distance < 1.25:
		get_parent().player_caught()