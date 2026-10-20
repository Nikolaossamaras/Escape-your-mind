extends Node2D

var dragged_piece: Node2D = null
var drag_offset: Vector2 = Vector2.ZERO
@onready var rsi:Label = $right_statue_indecator
@onready var si:CanvasLayer = $statue_indicator
@onready var sil:Label = $statue_indicator/statue_indicator_label
var hovered = null
@onready var AREAPATH =[
	"statue1/area1",
	"statue2/area2",
	"statue3/area3",
	"statue4/area4"
]
var leaving = false
var correct_statue = "area"+str(Global.cur_statue)
@export var debug:bool = false

func _ready() -> void:
	for i in range (1,5):
		var statue = get_node('statue'+str(i))
		statue.visible = true
		statue.process_mode = Node.PROCESS_MODE_INHERIT
	
	
	$statue1.visible = true
	$statue2.visible = true
	$statue3.visible = true
	$statue4.visible = true
	for n in range(1,5):
		var piece = get_node("statue"+str(n))
		piece.global_position.x = Global.statues_positions_level2[n]["x"]
		piece.global_position.y = Global.statues_positions_level2[n]["y"]
	if Global.statue1_entered_level2:
		$statue1.visible = false
	if Global.statue2_entered_level2:
		$statue2.visible = false
	if Global.statue3_entered_level2:
		$statue3.visible = false
	if Global.statue4_entered_level2:
		$statue4.visible = false
	if Global.statue_scene_that_the_statue_disapearead_statue1 == Global.cur_statue:
		$statue1.visible = true
	if Global.statue_scene_that_the_statue_disapearead_statue2 == Global.cur_statue:
		$statue2.visible = true
	if Global.statue_scene_that_the_statue_disapearead_statue3 == Global.cur_statue:
		$statue3.visible = true
	if Global.statue_scene_that_the_statue_disapearead_statue4 == Global.cur_statue:
		$statue4.visible = true
	if debug != true:
		if Global.cur_statue == null:
			get_tree().change_scene_to_file("res://scenes/level_2.tscn")
			return
	for path in AREAPATH:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))
	rsi.text = str(Global.cur_statue)
	si.visible = false
	if debug:
		debug_dump()
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		leaving=true
		save_all_positions()
		get_tree().change_scene_to_file("res://scenes/level_2.tscn")
	if Input.is_action_just_pressed("action") and hovered:
		match hovered.name:
			"area1":sil.text="1"
			"area2":sil.text="2"
			"area3":sil.text="3"
			"area4":sil.text="4"
		si.visible = true
		$Timer.start()
		
	if Input.is_action_just_pressed("left_click")and hovered:
		dragged_piece = hovered.get_parent()
		drag_offset = dragged_piece.global_position - get_global_mouse_position()
	if Input.is_action_just_released("left_click"):
		dragged_piece =null
	if dragged_piece:
		dragged_piece.global_position = get_global_mouse_position() + drag_offset		
		
func enter(area:Area2D):
	hovered = area


func exit(area:Area2D):
	if hovered == area:
		hovered = null
		
	
func save_all_positions():
	if leaving:
		for n in range (1,5):
			var piece = get_node("statue"+str(n))
			Global.statues_positions_level2[n]={
				"x":piece.global_position.x,
				"y":piece.global_position.y
			}
		

func _on_area_1_body_entered(body: Node2D) -> void:
	if not $statue1.visible:
		return
	if Global.statue1_entered_level2 !=true:
		if body == $position:
			Global.statue1_entered_level2 =true	
			Global.statue_scene_that_the_statue_disapearead_statue1 = Global.cur_statue

			if correct_statue == 'area1':
				Global.cur_correct_statues_level2+=1




func _on_area_2_body_entered(body: Node2D) -> void:
	if not $statue2.visible:
		return
	if Global.statue2_entered_level2 !=true:
		if body == $position:
			Global.statue2_entered_level2 =true	
			Global.statue_scene_that_the_statue_disapearead_statue2 = Global.cur_statue
			
			if correct_statue == 'area2':
				Global.cur_correct_statues_level2+=1




func _on_area_3_body_entered(body: Node2D) -> void:
	if not $statue3.visible:
		return
	if Global.statue3_entered_level2 !=true:
		if body == $position:
			Global.statue3_entered_level2 =true
			Global.statue_scene_that_the_statue_disapearead_statue3 = Global.cur_statue
				
			if correct_statue == 'area3':
				Global.cur_correct_statues_level2+=1


func _on_area_4_body_entered(body: Node2D) -> void:
	if not $statue4.visible:
		return
	if Global.statue4_entered_level2 !=true:	
		if body == $position:
			Global.statue4_entered_level2 =true
			Global.statue_scene_that_the_statue_disapearead_statue4 = Global.cur_statue
			if correct_statue == 'area4':
				Global.cur_correct_statues_level2+=1


func _on_area_1_body_exited(body: Node2D) -> void:
	if leaving:
		return
	if body == $position:
		Global.statue1_entered_level2 =false
		if correct_statue == 'area1':
			Global.cur_correct_statues_level2-=1


func _on_area_2_body_exited(body: Node2D) -> void:
	if leaving:
		return
	if body == $position:
		Global.statue2_entered_level2 =false
		if correct_statue == 'area2':
			Global.cur_correct_statues_level2-=1


func _on_area_3_body_exited(body: Node2D) -> void:
	if leaving:
		return
	if body == $position:
		Global.statue3_entered_level2 =false
		if correct_statue == 'area3':
			Global.cur_correct_statues_level2-=1


func _on_area_4_body_exited(body: Node2D) -> void:
	if leaving:
		return
	if body == $position:
		Global.statue4_entered_level2 =false
		if correct_statue == 'area4':
			Global.cur_correct_statues_level2-=1


func _on_timer_timeout() -> void:
	si.visible = false

func debug_dump(tag: String = "") -> void:
	print("========== DEBUG DUMP ", tag, " ==========")
	print("leaving=", leaving, " | debug=", debug)
	print("Global.cur_statue=", Global.cur_statue, " | correct_statue=", correct_statue)
	print("hovered=", hovered.name if hovered else null,
		" | dragged_piece=", dragged_piece.name if dragged_piece else null,
		" | drag_offset=", drag_offset)
	print("Global.cur_correct_statues_level2=", Global.cur_correct_statues_level2)

	for n in range(1, 5):
		var piece = get_node("statue" + str(n))
		print("--- statue", n, " ---")
		print("  node:    visible=", piece.visible,
			" | process_mode=", piece.process_mode,
			" | global_position=", piece.global_position)
		print("  saved:   ", Global.statues_positions_level2[n])
		print("  flags:   entered=", Global.get("statue%d_entered_level2" % n),
			" | placed_from=", Global.get("statue_scene_that_the_statue_disapearead_statue%d" % n))
	print("=================================================")
