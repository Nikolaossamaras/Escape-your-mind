extends Node2D
const VOLUME_STEP := 0.1
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		get_tree().change_scene_to_file(Global.previous_scene)
func _on_continue_pressed() -> void:
	get_tree().change_scene_to_file(Global.previous_scene)


func _on_settings_pressed() -> void:
	$Settings.visible = true

func _on_main_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	
func _on_sfx_up_pressed() -> void:
	Global.sfx_volume = snappedf(clampf(Global.sfx_volume + VOLUME_STEP, 0.0, 1.0), 0.01)
	print(Global.sfx_volume)


func _on_sfx_down_pressed() -> void:
	Global.sfx_volume = snappedf(clampf(Global.sfx_volume - VOLUME_STEP, 0.0, 1.0), 0.01)
	print(Global.sfx_volume)

func _on_music_down_pressed() -> void:
	Global.music_volume = snappedf(clampf(Global.music_volume - VOLUME_STEP, 0.0, 1.0), 0.01)
	print(Global.music_volume)

func _on_music_up_pressed() -> void:
	Global.music_volume = snappedf(clampf(Global.music_volume + VOLUME_STEP, 0.0, 1.0), 0.01)
	print(Global.music_volume)

func _on_close_pressed() -> void:
	$Settings.visible = false
