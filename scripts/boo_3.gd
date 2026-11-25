extends Node2D



func _ready() -> void:
	Global.play_sound("res://assets/music/sfx/scream.mp3")
	$Timer.start()
func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/level_3.tscn")
