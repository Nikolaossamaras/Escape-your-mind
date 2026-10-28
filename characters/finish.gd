extends Sprite2D

var body_entered = false

func _process(delta: float) -> void:
	if Global.cur_level == 2:
		if Global.level2_com:
			if body_entered:
				if Input.is_action_pressed("action"):
					get_tree().change_scene_to_file("res://scenes/win.tscn")
	elif Global.cur_level == 3:
		if Global.level3_com:
			if body_entered:
				if Input.is_action_pressed("action"):
					get_tree().change_scene_to_file("res://scenes/win.tscn")

func _on_use_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		body_entered = true


func _on_use_area_body_exited(body: Node2D) -> void:
	body_entered = false
