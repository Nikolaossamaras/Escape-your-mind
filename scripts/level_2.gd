extends Node2D

func _ready() -> void:
	$Player.position = Global.cur_position_level2
	Global.cur_level=2

func _process(delta: float) -> void:
	Global.cur_position_level2 = $Player.position
	if Input.is_action_just_pressed("action") and cab4:
		get_tree().change_scene_to_file("res://scenes/roses_hint.tscn")
	if Input.is_action_just_pressed("action") and roses:
		get_tree().change_scene_to_file("res://scenes/roses_puizzle.tscn")
	if Input.is_action_just_pressed("action") and cab2:
		Global.intrcab2 = true
		get_tree().change_scene_to_file("res://characters/code_input.tscn")
	if Input.is_action_just_pressed("action"):
		match cur_name:
			1:get_tree().change_scene_to_file("res://scenes/name1.tscn")
			2:get_tree().change_scene_to_file("res://scenes/name_2.tscn")
			3:get_tree().change_scene_to_file("res://scenes/name_3.tscn")
			4:get_tree().change_scene_to_file("res://scenes/name_4.tscn")
	if Input.is_action_just_pressed("action") and uv_light:
		get_tree().change_scene_to_file("res://scenes/uv_light_puzzle.tscn")		
			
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

var cab2 = false
func _on_cab_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cab2 = true


func _on_cab_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cab2 = false

var cur_name = null
func _on_name_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =1


func _on_name_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =null


func _on_name_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =2



func _on_name_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =null


func _on_name_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =null

func _on_name_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =3


func _on_name_4_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =4

func _on_name_4_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_name =null

var uv_light = false
func _on_uv_light_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		uv_light = true


func _on_uv_light_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		uv_light = false
