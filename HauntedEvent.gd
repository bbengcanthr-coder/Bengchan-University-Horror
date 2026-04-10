extends Area3D

@export var ghost_node: Node3D # เลือกผีที่จะปรากฏตัว
@export var scary_sound: AudioStreamPlayer3D
@export var is_one_shot: bool = true

func _on_body_entered(body):
	if body.name == "Player":
		trigger_scare()

func trigger_scare():
	if ghost_node:
		ghost_node.visible = true
		# ให้ผีขยับเล็กน้อยแล้วหายไป
		var tween = create_tween()
		tween.tween_property(ghost_node, "position", ghost_node.position + Vector3(0,0,-5), 1.0)
		tween.finished.connect(func(): ghost_node.visible = false)
	
	if scary_sound:
		scary_sound.play()
		
	if is_one_shot:
		queue_free() # ลบ Trigger นี้ทิ้งไม่ให้ซ้ำซาก
