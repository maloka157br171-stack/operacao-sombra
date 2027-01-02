extends StaticBody3D
var health: float = 100.0
var mesh_instance: MeshInstance3D
func _ready() -> void:
	var capsule := CapsuleMesh.new()
	capsule.radius = 0.34
	capsule.height = 1.7
	mesh_instance = MeshInstance3D.new()
	mesh_instance.mesh = capsule
	mesh_instance.position.y = 0.85
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.42, 0.12, 0.10)
	mat.roughness = 0.72
	mesh_instance.material_override = mat
	add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.34
	shape.height = 1.7
	collision.shape = shape
	collision.position.y = 0.85
	add_child(collision)
func apply_damage(amount: float) -> void:
	health -= amount
	if health <= 0.0:
		queue_free()
	else:
		var mat := mesh_instance.material_override as StandardMaterial3D
		mat.albedo_color = Color(0.85, 0.55, 0.12)
