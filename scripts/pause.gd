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


func _on_input_map_pressed() -> void:
	$keybinds.visible=true


func _on_exit_keys_pressed() -> void:
	$keybinds.visible=false


var action_changing="action"
var reading =false
func _input(event: InputEvent) -> void:
	if reading:
		if event is InputEventMouseMotion:
			return
		InputMap.action_erase_events(str(action_changing))
		InputMap.action_add_event(str(action_changing),event)
		var key_name = event.as_text()
		print(key_name)
		match action_changing:
			"action":$keybinds/action_label.text = key_name
			"back":$keybinds/back_label.text = key_name
			"pause":$keybinds/pause_label.text = key_name
			"q":$keybinds/Note_label.text = key_name
			
		reading = false



func _on_action_key_pressed() -> void:
	reading = true
	action_changing="action"

func _on_back_key_pressed() -> void:
	reading = true
	action_changing="back"


func _on_pause_key_pressed() -> void:
	reading = true
	action_changing="pause"


func _on_note_key_pressed() -> void:
	reading = true
	action_changing="q"
