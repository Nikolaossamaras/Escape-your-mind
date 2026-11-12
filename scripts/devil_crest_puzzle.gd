extends  Node2D

@onready var AREAPATHS = [
	"skulls/Skull1/area1",
	"skulls/Skull2/area2",
	"skulls/Skull3/area3",
	"skulls/Skull4/area4",
	"skulls/Skull5/area5",
	"skulls/Skull6/area6"
	
]

var hovered_area: Area2D = null
var dragged_piece: Node2D = null
var drag_offset: Vector2 = Vector2.ZERO

func _ready() -> void:
	for path in AREAPATHS:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		get_tree().change_scene_to_file("res://scenes/devil_crest_puzzle.tscn")
	if correct == 6:
		Global.hint_number_level1=8
		print("all correct")
		Global.devil_crest_puzzle_state = true		
		$correct.visible=true	
		Global.play_sound("res://assets/music/sfx/creak.mp3")
		$to_next_scene.start()
		correct =0
	if Input.is_action_just_pressed("left_click") and  hovered_area:
		dragged_piece = hovered_area.get_parent()
		drag_offset = dragged_piece.global_position - get_global_mouse_position()
	if Input.is_action_just_pressed("action") and  hovered_area:
		$backSkull.visible=true
		$Timer.start()
		if hovered_area.get_parent() != null:
			Global.play_sound("res://assets/music/sfx/creak.mp3") #replace
		match hovered_area.get_parent().name:
			"Skull1":$backSkull/Panel/Label.text="    !    "
			"Skull2":$backSkull/Panel/Label.text="    B    "
			"Skull3":$backSkull/Panel/Label.text="    3    "
			"Skull4":$backSkull/Panel/Label.text="    d    "
			"Skull5":$backSkull/Panel/Label.text="    %    "
			"Skull6":$backSkull/Panel/Label.text="    6    "
		
	if Input.is_action_just_released("left_click"):
		dragged_piece = null
	
	if dragged_piece:
		dragged_piece.global_position = get_global_mouse_position() + drag_offset
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_1.tscn")



func enter(area: Area2D) -> void:
	hovered_area = area

func exit(area: Area2D) -> void:
	if hovered_area == area:
		hovered_area = null


func _on_timer_timeout() -> void:
	$backSkull.visible=false


var correct = 0

func _on_area_1_body_entered(body: Node2D) -> void:
	print("entered ")
	if body.has_method("pos1"):
		print("entered pos1")
		correct+=1
		print(correct)


func _on_area_1_body_exited(body: Node2D) -> void:
	if body.has_method("pos1"):
		correct-=1
		print(correct)


func _on_area_2_body_entered(body: Node2D) -> void:
	if body.has_method("pos2"):
		print("entered pos2")
		correct+=1
		print(correct)


func _on_area_2_body_exited(body: Node2D) -> void:
	if body.has_method("pos2"):
		correct-=1
		print(correct)


func _on_area_3_body_entered(body: Node2D) -> void:
	if body.has_method("pos3"):
		print("entered pos3")
		correct+=1
		print(correct)


func _on_area_3_body_exited(body: Node2D) -> void:
	if body.has_method("pos3"):
		correct-=1
		print(correct)



func _on_area_4_body_entered(body: Node2D) -> void:
	if body.has_method("pos4"):
		print("entered pos4")
		correct+=1
		print(correct)


func _on_area_4_body_exited(body: Node2D) -> void:
	if body.has_method("pos4"):
		correct-=1
		print(correct)



func _on_area_5_body_entered(body: Node2D) -> void:
	if body.has_method("pos5"):
		print("entered pos5")
		correct+=1
		print(correct)


func _on_area_5_body_exited(body: Node2D) -> void:
	if body.has_method("pos5"):
		correct-=1
		print(correct)



func _on_area_6_body_entered(body: Node2D) -> void:
	if body.has_method("pos6"):
		print("entered pos6")
		correct+=1
		print(correct)


func _on_area_6_body_exited(body: Node2D) -> void:
	if body.has_method("pos6"):
		correct-=1
		print(correct)


func _on_to_next_scene_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")
