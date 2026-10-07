extends  Node2D

@onready var AREAPATHS = [
	"statue1/area1",
	"statue2/area2",
	"statue3/area3"
	
]

var hovered_area: Area2D = null
var dragged_piece: Node2D = null
var drag_offset: Vector2 = Vector2.ZERO

func _ready() -> void:
	for path in AREAPATHS:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))
		print(area)
	print("setup")


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://level_1.tscn")
	if Input.is_action_just_pressed("left_click") and  hovered_area:
		dragged_piece = hovered_area.get_parent()
		drag_offset = dragged_piece.global_position - get_global_mouse_position()
	if Input.is_action_just_released("left_click"):
		dragged_piece = null
	
	if dragged_piece:
		dragged_piece.global_position = get_global_mouse_position() + drag_offset		
		
	
func enter(area: Area2D) -> void:
	print("enter")
	hovered_area = area

func exit(area: Area2D) -> void:
	print("exit")
	if hovered_area == area:
		hovered_area = null
