extends Node2D
@onready var ghost =preload("res://characters/ghost.tscn")
@onready var hint_canvas = $Player/Hint
@onready var hint_txt = $Player/Hint/hint_text
var ask_hint = false


var hints = [
	"The list will guide you",
	"The volume will lead you",
	"The red keys",
	"Just use ai if you don't know i guess it's just code",
	"Get the key from the top",
	"Get the wires",
	"Power up the generator",
	"look at the mirror",
	"Open the cabinet"
]
func _ready() -> void:
	$DirectionalLight2D.visible=true
	pos()
	Global.cur_level =3
	$Player.position = Global.cur_position_level3



func pos():
	while true:
		await get_tree().create_timer(0.1).timeout
		Global.cur_position_level3 = $Player.position
func spawn_ghost(spawnpoint,dir):
	if spawnpoint == null:
		print("No spawnpoint entered")
		return
	else:
		Global.play_sound("res://assets/music/sfx/spawn.mp3")
	var enemy = ghost.instantiate()
	enemy.direction = dir
	add_child(enemy)
	enemy.global_position = spawnpoint.global_position
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("action"):
		var chance = randf()

		if chance < 0.20:
			get_tree().change_scene_to_file("res://boo_3.tscn")
			
	if Input.is_action_just_pressed("left_click"):
		ask_hint = true
	if ask_hint:
		hint_canvas.visible=true
		if Global.hints_available_level3 !=0: 
			hint_txt.text = hints[Global.hint_number_level3-1]
			Global.hints_available_level3-=1
			ask_hint = false
		else:
			hint_txt.text="No hints available"
			ask_hint = false
		start_timer_hint()
	if Global.spawn_ghost:
		match Global.spawn_ghost:
			1:	spawn_ghost($Spawns/spawn1,0)
			2:	spawn_ghost($Spawns/spawn2,0)
			3:	spawn_ghost($Spawns/spawn3,1)
		Global.spawn_ghost =null
	if Input.is_action_just_pressed("action")and itemIntrId:
		match itemIntrId: #transactions to subscenes of level3 in order.
			1:get_tree().change_scene_to_file("res://shelf_1_room_1_level_3.tscn")
			2:get_tree().change_scene_to_file("res://scenes/shelf_2_room_1_level_3.tscn")
			3:get_tree().change_scene_to_file("res://computer_room_2_level_3.tscn")
			4:get_tree().change_scene_to_file("res://cab1_room2_level3.tscn")
			7:get_tree().change_scene_to_file("res://roof_room_3_level_3.tscn")
			5:get_tree().change_scene_to_file("res://scenes/generator.tscn")
			6:get_tree().change_scene_to_file("res://cab_1_room_3_level_3.tscn")
			8:get_tree().change_scene_to_file("res://scenes/cab_1_room_4_level_3.tscn")
			9:get_tree().change_scene_to_file("res://scenes/mirror.tscn")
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

func start_timer_hint():
	await get_tree().create_timer(2.0).timeout
	hint_canvas.visible = false
