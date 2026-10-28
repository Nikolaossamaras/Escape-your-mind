extends Sprite2D

var body_entered = false

func _process(delta: float) -> void:
	if Global.Door10state =="opened":
		self.queue_free()
	else:
		self.visible=true
	if body_entered:
		if Input.is_action_pressed("action"):
			get_tree().change_scene_to_file("res://characters/code_input.tscn")
			Global.intrDoor10 = true
			print("interacted with door4")

func _on_use_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		body_entered = true


func _on_use_area_body_exited(body: Node2D) -> void:
	body_entered = false
