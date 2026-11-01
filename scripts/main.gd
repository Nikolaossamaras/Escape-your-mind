extends Node2D

const VOLUME_STEP := 0.1


func _on_level_1_pressed() -> void:
	Global.Door1state ="closed"
	Global.Door2state ="closed"
	Global.Door3state ="closed"
	Global.Door4state ="closed"
	Global.cur_position_level1=Vector2(765, 625)
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")


func _on_level_2_pressed() -> void:
	Global.cur_correct_statues_level2=Vector2(258, 595)
	Global.Door5state ="closed"
	Global.Door6state ="closed"
	Global.Door7state ="closed"
	Global.Door8state ="closed"
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")


func _on_level_3_pressed() -> void:
	Global.cur_position_level3=Vector2(831,598)
	Global.Door9state ="closed"
	Global.Door10state="closed"
	Global.Door11state="closed"
	get_tree().change_scene_to_file("res://scenes/level_3.tscn")


func _on_close_pressed() -> void:
	$Levels.visible = false
	$Settings.visible = false


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_setting_pressed() -> void:
	$Settings.visible = true


func _on_play_pressed() -> void:
	$Levels.visible = true


func _on_sfx_up_pressed() -> void:
	Global.sfx_volume = snappedf(clampf(Global.sfx_volume + VOLUME_STEP, 0.0, 1.0), 0.01)


func _on_sfx_down_pressed() -> void:
	Global.sfx_volume = snappedf(clampf(Global.sfx_volume - VOLUME_STEP, 0.0, 1.0), 0.01)


func _on_music_down_pressed() -> void:
	Global.music_volume = snappedf(clampf(Global.music_volume - VOLUME_STEP, 0.0, 1.0), 0.01)


func _on_music_up_pressed() -> void:
	Global.music_volume = snappedf(clampf(Global.music_volume + VOLUME_STEP, 0.0, 1.0), 0.01)
