extends Node3D
const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const TARGET_SCRIPT = preload("res://scripts/target.gd")
func _ready() -> void:
	_build_environment()
	_build_level()
	_spawn_targets()
	var player := CharacterBody3D.new()
	player.name = "Player"
	player.set_script(PLAYER_SCRIPT)
	player.position = Vector3(0, 1.0, 7)
	add_child(player)
func _build_environment() -> void:
	var world_env := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.sky = Sky.new()
	env.sky.sky_material = ProceduralSkyMaterial.new()
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.48, 0.53, 0.62)
	env.ambient_light_energy = 0.55
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	world_env.environment = env
	add_child(world_env)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -28, 0)
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	add_child(sun)
func _build_level() -> void:
	_box("Concrete floor", Vector3(0, -0.25, 0), Vector3(24, 0.5, 30), Color(0.19, 0.21, 0.22))
	_box("Back wall", Vector3(0, 2, -14), Vector3(24, 4, 0.5), Color(0.25, 0.27, 0.28))
	_box("Left wall", Vector3(-12, 2, 0), Vector3(0.5, 4, 30), Color(0.22, 0.24, 0.25))
	_box("Right wall", Vector3(12, 2, 0), Vector3(0.5, 4, 30), Color(0.22, 0.24, 0.25))
	_box("Front wall", Vector3(0, 2, 15), Vector3(24, 4, 0.5), Color(0.25, 0.27, 0.28))
	_box("Low cover A", Vector3(-4.5, 0.65, -3), Vector3(3.2, 1.3, 0.6), Color(0.32, 0.29, 0.24))
	_box("Low cover B", Vector3(4.5, 0.65, -7), Vector3(3.2, 1.3, 0.6), Color(0.32, 0.29, 0.24))
	_box("Pillar A", Vector3(-7, 1.5, -8), Vector3(1.1, 3, 1.1), Color(0.28, 0.30, 0.31))
	_box("Pillar B", Vector3(7, 1.5, -2), Vector3(1.1, 3, 1.1), Color(0.28, 0.30, 0.31))
	_box("Divider", Vector3(0, 1.4, -11), Vector3(8, 2.8, 0.35), Color(0.27, 0.29, 0.30))
func _box(label: String, pos: Vector3, size: Vector3, tint: Color) -> void:
	var body := StaticBody3D.new()
	body.name = label
	body.position = pos
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	var material := StandardMaterial3D.new()
	material.albedo_color = tint
	material.roughness = 0.88
	mesh.material_override = material
	body.add_child(mesh)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	body.add_child(collision)
	add_child(body)
func _spawn_targets() -> void:
	for i in range(5):
		var target := StaticBody3D.new()
		target.name = "TrainingTarget_%02d" % (i + 1)
		target.set_script(TARGET_SCRIPT)
		target.position = Vector3(-8 + i * 4, 0, -10 + (i % 2) * 2)
		add_child(target)
