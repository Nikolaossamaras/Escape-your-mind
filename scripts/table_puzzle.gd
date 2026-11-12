extends Node2D

var hovered_area: Area2D = null
var dragged_piece: Node2D = null
var drag_offset: Vector2 = Vector2.ZERO

@onready var AREA_PATHS = [
	"pieces/piece1/area1",
	"pieces/piece2/area2",
	"pieces/piece3/area3",
	"pieces/piece4/area4",
	"pieces/piece5/area5",
	"pieces/piece6/area6"
]

func _ready() -> void:
	for path in AREA_PATHS:
		var area: Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))

func _process(delta: float) -> void:
	if correct_pieces ==6:
		Global.hint_number_level1=6
		$LabyrinthPuzzle.visible = true
		$pieces/piece1.visible = false
		$pieces/piece2.visible = false
		$pieces/piece3.visible = false
		$pieces/piece4.visible = false
		$pieces/piece5.visible = false
		$pieces/piece6.visible = false
		$pieces_place/piece1.visible = false
		$pieces_place/piece2.visible = false
		$pieces_place/piece3.visible = false
		$pieces_place/piece4.visible = false
		$pieces_place/piece5.visible = false
		$pieces_place/piece6.visible = false
		
	if Input.is_action_just_pressed("reset"):
		get_tree().change_scene_to_file("res://scenes/table_puzzle.tscn")
	if Input.is_action_just_pressed("left_click") and hovered_area:
		Global.play_sound("res://assets/music/sfx/chair.mp3")
		dragged_piece = hovered_area.get_parent()
		drag_offset = dragged_piece.global_position - get_global_mouse_position()

	if Input.is_action_just_released("left_click") :
		Global.play_sound("none")
		dragged_piece = null
		
	

	if dragged_piece:
		dragged_piece.global_position = get_global_mouse_position() + drag_offset
func enter(area: Area2D) -> void:
	hovered_area = area

func exit(area: Area2D) -> void:
	if hovered_area == area:
		hovered_area = null


var correct_pieces = 0

func _on_area_6_body_entered(body: Node2D) -> void:
	if body.has_method("piece1loc"):
		correct_pieces +=1


func _on_area_5_body_entered(body: Node2D) -> void:
	if body.has_method("piece2loc"):
		correct_pieces +=1


func _on_area_4_body_entered(body: Node2D) -> void:
	if body.has_method("piece3loc"):
		correct_pieces +=1


func _on_area_3_body_entered(body: Node2D) -> void:
	if body.has_method("piece4loc"):
		correct_pieces +=1


func _on_area_2_body_entered(body: Node2D) -> void:
	if body.has_method("piece5loc"):
		correct_pieces +=1


func _on_area_1_body_entered(body: Node2D) -> void:
	if body.has_method("piece6loc"):
		correct_pieces +=1


func _on_area_1_body_exited(body: Node2D) -> void:
	if body.has_method("piece6loc"):
		correct_pieces -=1


func _on_area_2_body_exited(body: Node2D) -> void:
	if body.has_method("piece5loc"):
		correct_pieces -=1


func _on_area_3_body_exited(body: Node2D) -> void:
	if body.has_method("piece4loc"):
		correct_pieces -=1


func _on_area_4_body_exited(body: Node2D) -> void:
	if body.has_method("piece3loc"):
		correct_pieces -=1


func _on_area_5_body_exited(body: Node2D) -> void:
	if body.has_method("piece2loc"):
		correct_pieces -=1


func _on_area_6_body_exited(body: Node2D) -> void:
	if body.has_method("piece1loc"):
		correct_pieces -=1


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")
