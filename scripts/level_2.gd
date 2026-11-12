extends Node2D

var monkey =preload("res://characters/monkey.tscn")
var spawn1 = false
var spawn2 = false
var spawn3 = false
@export var debug = false

var hints = [
	"Count the roses of the same color \nas the ones on the table",
	"The names hide numbers , Use the names on the walls",
	"It's just numbered symbols!",
	"Follow the road",
	"fill the letters",
	"Place the statues"
]

func spawn_nun(spawn_point: Node2D, dir: int) -> void:
	
	if spawn_point == null:
		push_warning("Spawn point not assigned")
		return
	else:
		Global.play_sound("res://assets/music/sfx/spawn.mp3")
	var enemy = monkey.instantiate()
	enemy.direction = dir
	add_child(enemy)
	enemy.global_position = spawn_point.global_position

func _ready() -> void:
	Global.count(Global.cur_level)
	if int(Global.cur_correct_statues_level2) == 4:
		Global.level2_com = true
	$Player.position = Global.cur_position_level2
	Global.cur_level=2
	
var can_m3_spawn =true
var ask_hint = false
@onready var hint_canvas = $Player/Hint
@onready var hint_txt = $Player/Hint/Panel/hint_text
func start_timer_hint():
	await get_tree().create_timer(2.0).timeout
	hint_canvas.visible = false
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_click"):
		ask_hint = true
	if ask_hint:
		hint_canvas.visible=true
		if Global.hints_available_level2 !=0: 
			hint_txt.text = hints[Global.hint_number_level2-1]
			Global.hints_available_level2-=1
			ask_hint = false
		else:
			hint_txt.text="No hints available"
			ask_hint = false
		start_timer_hint()
	if sm2:
		sm2 = false
		await get_tree().create_timer(0.3).timeout
		Global.spawnMonkey2 = true
	if Global.spawnMonkey1:
		Global.spawnMonkey1 = false
		await get_tree().create_timer(0.4).timeout
		spawn1 = true
	elif Global.spawnMonkey2:
		Global.spawnMonkey2 = false
		if can_m3_spawn:
			spawn2 = true
			can_m3_spawn = false
			$m2_cd.start()
	elif Global.spawnMonkey3:
		Global.spawnMonkey3 = false
		spawn3 = true
	else:
		pass
	if spawn1:
		spawn1 = false
		spawn_nun($spawns/spawn1/CollisionShape2D, 0)  # UP
	if spawn2:
		spawn2 = false
		spawn_nun($spawns/spawn2/CollisionShape2D, 2)  # DOWN
	if spawn3:
		spawn3 = false
		spawn_nun($spawns/spawn3/CollisionShape2D, 2)  # LEFT
	if debug:
		if Input.is_action_just_pressed("back"):
			spawn2 =true
			spawn1=true
			spawn3=true
	if Input.is_action_just_pressed("action"):
		var chance = randf()

		if chance < 0.20:
			get_tree().change_scene_to_file("res://scenes/jumpscare_level_2.tscn")
	if Input.is_action_just_pressed("action")and Global.collected_statues_level2_all:
		if cur_statue != null:
			match cur_statue:
				1:Global.cur_statue = 1
				2:Global.cur_statue = 2
				3:Global.cur_statue = 3
				4:Global.cur_statue = 4
			get_tree().change_scene_to_file("res://scenes/statue_place_level_2.tscn")
		else:
			print("you haven't entered a statue_position area")
	if Input.is_action_just_pressed("action")and cab3:
		Global.play_sound("res://assets/music/sfx/creak.mp3")
		Global.intrcab3 = true
		get_tree().change_scene_to_file("res://characters/code_input.tscn")
	Global.cur_position_level2 = $Player.position
	if Input.is_action_just_pressed("action")and gap_fill:
		get_tree().change_scene_to_file("res://scenes/gap_filling_puz.tscn")
	if Input.is_action_just_pressed("action")and map:
		get_tree().change_scene_to_file("res://scenes/map_level.tscn")
	if Input.is_action_just_pressed("action")and cab1:
		Global.play_sound("res://assets/music/sfx/creak.mp3")
		get_tree().change_scene_to_file("res://scenes/note_level_2_map.tscn")
	
	if Input.is_action_just_pressed("action") and cab4:
		Global.play_sound("res://assets/music/sfx/creak.mp3")
		get_tree().change_scene_to_file("res://scenes/roses_hint.tscn")
	if Input.is_action_just_pressed("action") and roses:
		get_tree().change_scene_to_file("res://scenes/roses_puizzle.tscn")
	if Input.is_action_just_pressed("action") and cab2:
		Global.play_sound("res://assets/music/sfx/creak.mp3")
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

var cab1 =false
func _on_cab_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cab1 =true


func _on_cab_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cab1 =false

var map = false

func _on_town_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		map =false


func _on_town_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		map =true



var gap_fill = false
func _on_number_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		gap_fill =true

func _on_number_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		gap_fill =false

var cab3 = false
func _on_cab_3_body_entered(body: Node2D) -> void:
		if body.has_method("player"):
			cab3 =true


func _on_cab_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cab3 =false

var cur_statue = null
func _on_statue_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=1


func _on_statue_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=null


func _on_statue_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=2


func _on_statue_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=null


func _on_statue_3_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=null


func _on_statue_3_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=3


func _on_statue_4_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=4


func _on_statue_4_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		cur_statue=null

var sm2 = false
func _on_spawn_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		sm2 = true

func _on_spawn_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		sm2 = false


func _on_m_2_cd_timeout() -> void:
	can_m3_spawn = true
