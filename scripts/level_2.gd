extends Node2D

func _ready() -> void:
	$Player.position = Global.cur_position_level2
	Global.cur_level=2

func _process(delta: float) -> void:
	Global.cur_position_level2 = $Player.position
	if Input.is_action_just_pressed("action") and cab4:
		print("tp")
		get_tree().change_scene_to_file("res://scenes/roses_hint.tscn")
	if Input.is_action_just_pressed("action") and roses:
		print("tp")
		get_tree().change_scene_to_file("res://scenes/roses_puizzle.tscn")

var cab4=false
func _on_cab_4_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
			cab4 = true


func _on_cab_4_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cab4=false

var  roses = false
func _on_roses_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		roses = true

func _on_roses_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		roses = false
