extends Node2D

func _ready() -> void:
	Global.play_sound("res://assets/music/sfx/scream.mp3")
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")
