extends Node2D

func _input(event: InputEvent) -> void:
	if event.is_action("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")
		Global.hint_number_level3 =9
