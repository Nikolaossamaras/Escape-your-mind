extends Node2D

func _ready() -> void:
	if Global.glasses_level3_room2:
		Global.hint_number_level3 =4
		$blue.visible = true
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")
