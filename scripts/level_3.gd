extends Node2D

func _ready() -> void:
	pos()
	Global.cur_level =3
	$Player.position = Global.cur_position_level3

func pos():
	while true:
		await get_tree().create_timer(0.1).timeout
		Global.cur_position_level3 = $Player.position
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("action")and itemIntrId:
		match itemIntrId: #transactions to subscenes of level3 in order.
			1:get_tree().change_scene_to_file("res://shelf_1_room_1_level_3.tscn")
			2:get_tree().change_scene_to_file("res://scenes/shelf_2_room_1_level_3.tscn")
			3:get_tree().change_scene_to_file("res://computer_room_2_level_3.tscn")
			4:get_tree().change_scene_to_file("res://cab1_room2_level3.tscn")
			7:get_tree().change_scene_to_file("res://roof_room_3_level_3.tscn")
			5:pass
			6:get_tree().change_scene_to_file("res://cab_1_room_3_level_3.tscn")
			8:pass
			9:pass
var itemIntrId = null
func _on_shelf_1_room_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 1

func _on_shelf_1_room_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_shelf_2_room_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 2


func _on_shelf_2_room_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_computer_room_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 3


func _on_computer_room_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_cab_room_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 4
		


func _on_cab_room_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_generator_room_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 5


func _on_generator_room_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_cab_room_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 6


func _on_cab_room_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_labyrinth_room_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_labyrinth_room_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 7


func _on_cab_room_4_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null


func _on_cab_room_4_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 8

func _on_mirror_room_4_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = 9


func _on_mirror_room_4_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		itemIntrId = null
