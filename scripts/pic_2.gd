extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		Global.spawnnun3=true
		get_tree().change_scene_to_file("res://scenes/level_1.tscn")
