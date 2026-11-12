extends Node2D

@export var debug = false

var nun = preload("res://characters/nun.tscn")
var escape = false
var hints =[
	"The words will guide you use your \nlighter to uncover them",
	"The Pictures hide the answer",
	"Your scars shape you",
	"Make your way out from the labyrith",
	"count the turns",
	"follow the light",
	"look under the skeletons",
	"Collect the statues",
	"place them on the wall in the green spots",
	"Touch the cross"	
]
@onready var hint_panel = $Player/hints
@onready var hint_txt = $Player/hints/hint
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hint_panel.visible=false
	Global.count(Global.cur_level)
	Global.cur_level=1
	if Global.spawnnun4:
		Global.spawnnun4=false
		spawn_nun($spawn2/CollisionShape2D, 0)
	if Global.spawnnun3:
		Global.spawnnun3=false
		spawn_nun($spawn3/CollisionShape2D, 2)
	if Global.spawnnun5:
		Global.spawnnun5=false
		get_tree().change_scene_to_file("res://boo.tscn")
	
	if Global.spawnnun2:
		Global.spawnnun2=false
		spawn_nun($spawn1/CollisionShape2D, 1)
	if Global.cross_pressed>=2:
		escape = true
	if Global.statues_correct ==3:
		Global.unlock_crest = true
		Global.hint_number_level1=10
	else:
		Global.unlock_crest = false
	if Global.spawnnun1:
		Global.spawnnun1 = false
		spawn_nun($spawn1/CollisionShape2D, 1)
	$Player.position = Global.cur_position_level1
	print(Global.cur_position_level1)

var spawn1 = false
var spawn2 = false
var spawn3 = false
var can_escape = false

var cabinet1= false
var picture1 = false
var picture2 = false
var picture3 = false
var picture4 = false
var picture5 = false
var cross = false
var chair_puzzle = false
var cab2 = false
var cab3 = false
var sta1 =false
var sta2=false
var sta3=false

@export var spawn_point_1: Node2D
@export var spawn_point_2: Node2D
@export var spawn_point_3: Node2D

func spawn_nun(spawn_point: Node2D, dir: int) -> void:
	
	if spawn_point == null:
		push_warning("Spawn point not assigned")
		return
	else:
		Global.play_sound("res://assets/music/sfx/spawn.mp3")
	var enemy = nun.instantiate()
	enemy.direction = dir
	add_child(enemy)
	enemy.global_position = spawn_point.global_position
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Global.cur_position_level1 = $Player.position
	if Input.is_action_just_pressed("left_click"):
		if Global.hints_available_level1 !=0:
			Global.hints_available_level1-=1
			hint_txt.text=str(hints[Global.hint_number_level1-1])
			hint_panel.visible=true
			await get_tree().create_timer(3.0).timeout
			hint_panel.visible =false
			
	if Global.intrDoor1 or Global.intrDoor2 or Global.intrDoor3 or Global.intrDoor4:
		get_tree().change_scene_to_file("res://characters/code_input.tscn")
	if Input.is_action_just_pressed("action"):
		var chance = randf()

		if chance < 0.25:
			get_tree().change_scene_to_file("res://scenes/boo.tscn")
	if spawn1:
		spawn1 = false
		spawn_nun($spawn1/CollisionShape2D, 1)  # UP
	if spawn2:
		spawn2 = false
		spawn_nun($spawn2/CollisionShape2D, 0)  # DOWN
	if spawn3:
		spawn3 = false
		spawn_nun($spawn3/CollisionShape2D, 2)  # LEFT
	if debug:
		if Input.is_action_just_pressed("back"):
			spawn2 =true
			spawn1=true
			spawn3=true
	if escape:
		if Input.is_action_just_pressed("action") and can_escape:
			get_tree().change_scene_to_file("res://scenes/win.tscn")
			
	if Global.unlock_crest:
		if Input.is_action_just_pressed("action") and cross:
			get_tree().change_scene_to_file("res://scenes/touch_cross_1.tscn")
			
	if Global.statues_collected >=3:
		if Input.is_action_just_pressed("action") and sta1:
			get_tree().change_scene_to_file("res://scenes/statue_1_loc.tscn")
			
		if Input.is_action_just_pressed("action") and sta2:
			get_tree().change_scene_to_file("res://scenes/statue_2_loc.tscn")
			
		if Input.is_action_just_pressed("action") and sta3:
			get_tree().change_scene_to_file("res://scenes/statue_3_loc.tscn")
	var table_puzzle_1_time = true		
	if Input.is_action_just_pressed("action") and chair_puzzle:
		get_tree().change_scene_to_file("res://scenes/table_puzzle.tscn")
		if table_puzzle_1_time:
			table_puzzle_1_time=false
			Global.hint_number_level1=5
		
	if Input.is_action_just_pressed("action") and picture1:
		if first_time_pic:
			Global.hint_number_level1=3
			first_time_pic=false
		get_tree().change_scene_to_file("res://scenes/pic_1.tscn")
		
	if Input.is_action_just_pressed("action") and picture2:
		if first_time_pic:
			Global.hint_number_level1=3
			first_time_pic=false
		get_tree().change_scene_to_file("res://scenes/pic_2.tscn")
		
	if Input.is_action_just_pressed("action") and picture3:
		if first_time_pic:
			Global.hint_number_level1=3
			first_time_pic=false
		get_tree().change_scene_to_file("res://scenes/pic_3.tscn")
		
	if Input.is_action_just_pressed("action") and picture4:
		if first_time_pic:
			Global.hint_number_level1=3
			first_time_pic=false
		get_tree().change_scene_to_file("res://scenes/pic_4.tscn")
		
	if Input.is_action_just_pressed("action") and picture5:
		if first_time_pic:
			Global.hint_number_level1=3
			first_time_pic=false
		get_tree().change_scene_to_file("res://scenes/pic_5.tscn")
		
	
	if Input.is_action_just_pressed("action") and cabinet1:
		Global.play_sound("res://assets/music/sfx/creak.mp3")
		get_tree().change_scene_to_file("res://scenes/book_puzzle.tscn")
		
	if Input.is_action_pressed("q"):
		get_tree().change_scene_to_file("res://scenes/note_puzzle.tscn")
		
	if Input.is_action_just_pressed("action") and cab2:
		Global.play_sound("res://assets/music/sfx/creak.mp3")
		get_tree().change_scene_to_file("res://scenes/devil_crest_puzzle.tscn")
		
	if Input.is_action_just_pressed("action") and cab3 and Global.devil_crest_puzzle_state:
		Global.play_sound("res://assets/music/sfx/creak.mp3")
		get_tree().change_scene_to_file("res://scenes/statues.tscn")
		



func _on_cabinet_room_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cabinet1=true


func _on_cabinet_room_1_body_exited(body: Node2D) -> void:
		if body.has_method("player"):
			cabinet1=false

var first_time_pic =true
func _on_picture_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		picture1=true



func _on_picture_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		picture1=false


func _on_picture_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		picture2=true



func _on_picture_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		picture2=false


func _on_picture_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		picture3=true


func _on_picture_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		picture3=false


func _on_picture_4_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		picture4=true


func _on_picture_4_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		picture4=false


func _on_picture_5_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		picture5=true


func _on_picture_5_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		picture5=false




func _on_chair_puzzle_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		chair_puzzle = true


func _on_chair_puzzle_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		chair_puzzle = false



func _on_cabinet_2_room_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cab2=true


func _on_cabinet_2_room_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cab2=false



func _on_cabinet_room_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cab3=false


func _on_cabinet_room_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cab3=true


func _on_statue_loc_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		sta1=false


func _on_statue_loc_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		sta1=true

func _on_statue_loc_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		sta2=false


func _on_statue_loc_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		sta2=true


func _on_statue_loc_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		sta3=false


func _on_statue_loc_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		sta3=true


func _on_cross_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cross=true



func _on_cross_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cross=true


func _on_escape_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		can_escape=true


func _on_cross_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cross=false

func _on_cross_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cross=false


func _on_escape_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		can_escape=false
