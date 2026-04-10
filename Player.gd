extends CharacterBody3D

@export var SPEED = 3.0
@export var MOUSE_SENSITIVITY = 0.1
@export var SANITY_DRAIN_RATE = 0.5

var sanity = 100.0
@onready var flashlight = $Head/Flashlight # สมมติว่ามี SpotLight3D อยู่ใน Scene

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
	# หมุนมุมกล้องด้วยเมาส์
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * MOUSE_SENSITIVITY))
		$Head.rotate_x(deg_to_rad(-event.relative.y * MOUSE_SENSITIVITY))
		$Head.rotation.x = clamp($Head.rotation.x, deg_to_rad(-80), deg_to_rad(80))

	# เปิด-ปิดไฟฉาย
	if event.is_action_pressed("flashlight_toggle"):
		flashlight.visible = !flashlight.visible
		play_flashlight_sound()

func _physics_process(delta):
	# ระบบเดินพื้นฐาน
	var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	# ระบบลดค่าสติเมื่ออยู่ในความมืด
	update_sanity(delta)

func update_sanity(delta):
	if !flashlight.visible:
		sanity -= SANITY_DRAIN_RATE * delta
	
	if sanity < 30:
		apply_horror_effects() # จอเริ่มเบลอ หรือได้ยินเสียงหลอน

func apply_horror_effects():
	# ใส่โค้ดควบคุม Shaders หรือ Sound ตรงนี้
	pass

func play_flashlight_sound():
	# ใส่โค้ดเสียง "คลิก"
	pass
