extends CharacterBody3D
const WALK_SPEED := 4.2
const SPRINT_SPEED := 6.2
const CROUCH_SPEED := 2.2
const JUMP_VELOCITY := 4.2
const MOUSE_SENSITIVITY := 0.0022
const MAGAZINE_SIZE := 30
const DAMAGE := 34.0
const RANGE := 120.0
var ammo := MAGAZINE_SIZE
var reserve_ammo := 90
var reloading := false
var crouched := false
var standing_height := 1.75
var crouch_height := 1.15
var camera: Camera3D
var hud: Label
var shot_cooldown := 0.0
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_setup_input()
	_build_body()
	_build_hud()
func _setup_input() -> void:
	_add_key("move_forward", KEY_W)
	_add_key("move_back", KEY_S)
	_add_key("move_left", KEY_A)
	_add_key("move_right", KEY_D)
	_add_key("sprint", KEY_SHIFT)
	_add_key("crouch", KEY_CTRL)
	_add_key("jump", KEY_SPACE)
	_add_key("reload", KEY_R)
	_add_key("interact", KEY_E)
	if not InputMap.has_action("fire"):
		InputMap.add_action("fire")
	var mouse := InputEventMouseButton.new()
	mouse.button_index = MOUSE_BUTTON_LEFT
	InputMap.action_add_event("fire", mouse)
func _add_key(action: String, keycode: Key) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	var event := InputEventKey.new()
	event.physical_keycode = keycode
	InputMap.action_add_event(action, event)
func _build_body() -> void:
	var collision := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.34
	capsule.height = standing_height
	collision.shape = capsule
	collision.position.y = standing_height * 0.5
	add_child(collision)
	camera = Camera3D.new()
	camera.position = Vector3(0, 1.55, 0)
	camera.current = true
	camera.fov = 82.0
	add_child(camera)
func _build_hud() -> void:
	var layer := CanvasLayer.new()
	hud = Label.new()
	hud.position = Vector2(18, 670)
	hud.add_theme_font_size_override("font_size", 20)
	hud.add_theme_color_override("font_color", Color(0.92, 0.94, 0.90))
	layer.add_child(hud)
	var crosshair := Label.new()
	crosshair.text = "+"
	crosshair.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	crosshair.position = Vector2(-8, -18)
	crosshair.add_theme_font_size_override("font_size", 28)
	crosshair.add_theme_color_override("font_color", Color(0.92, 0.96, 0.90))
	layer.add_child(crosshair)
	add_child(layer)
	_update_hud()
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		camera.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-85), deg_to_rad(85))
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton and event.pressed and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _physics_process(delta: float) -> void:
	shot_cooldown = maxf(0.0, shot_cooldown - delta)
	if not is_on_floor():
		velocity.y -= float(ProjectSettings.get_setting("physics/3d/default_gravity")) * delta
	if Input.is_action_just_pressed("jump") and is_on_floor() and not crouched:
		velocity.y = JUMP_VELOCITY
	_handle_crouch()
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var speed := WALK_SPEED
	if crouched:
		speed = CROUCH_SPEED
	elif Input.is_action_pressed("sprint"):
		speed = SPRINT_SPEED
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed * 8.0 * delta)
		velocity.z = move_toward(velocity.z, 0, speed * 8.0 * delta)
	move_and_slide()
	if Input.is_action_just_pressed("fire"):
		_fire()
	if Input.is_action_just_pressed("reload"):
		_reload()
	if Input.is_action_just_pressed("interact"):
		_interact()
func _handle_crouch() -> void:
	if Input.is_action_just_pressed("crouch"):
		crouched = not crouched
		var shape := get_child(0) as CollisionShape3D
		var capsule := shape.shape as CapsuleShape3D
		capsule.height = crouch_height if crouched else standing_height
		shape.position.y = capsule.height * 0.5
		camera.position.y = 1.0 if crouched else 1.55
func _fire() -> void:
	if reloading or shot_cooldown > 0.0:
		return
	if ammo <= 0:
		_update_hud()
		return
	ammo -= 1
	shot_cooldown = 0.105
	var origin := camera.global_position
	var endpoint := origin - camera.global_basis.z * RANGE
	var query := PhysicsRayQueryParameters3D.create(origin, endpoint)
	query.exclude = [get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty():
		var collider = hit.get("collider")
		if collider and collider.has_method("apply_damage"):
			collider.apply_damage(DAMAGE)
	_update_hud()
func _reload() -> void:
	if reloading or ammo == MAGAZINE_SIZE or reserve_ammo <= 0:
		return
	reloading = true
	hud.text = "RECARREGANDO..."
	await get_tree().create_timer(1.65).timeout
	var needed := MAGAZINE_SIZE - ammo
	var loaded := mini(needed, reserve_ammo)
	ammo += loaded
	reserve_ammo -= loaded
	reloading = false
	_update_hud()
func _interact() -> void:
	var origin := camera.global_position
	var endpoint := origin - camera.global_basis.z * 3.0
	var query := PhysicsRayQueryParameters3D.create(origin, endpoint)
	query.exclude = [get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty():
		var object = hit.get("collider")
		if object and object.has_method("interact"):
			object.interact()
func _update_hud() -> void:
	if is_instance_valid(hud):
		hud.text = "M4 | %02d / %02d     %s" % [ammo, reserve_ammo, "AGACHADO" if crouched else ""]
