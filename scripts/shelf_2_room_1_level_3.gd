extends Node2D

@onready var AREAPATHS =[
	"water/area1",
	"Grape/area2",
	"lemon/area3",
	"strawberry/area4",
	"ruler/area5"
]

var hovered = null
var dragPiece = null
var dragOffset = Vector2.ZERO

func _ready() -> void:
	for path in AREAPATHS:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))

func enter(area):
	hovered = area

func exit(area):
	if hovered == area:
		hovered = null
		
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")
	if Input.is_action_just_pressed("left_click")and hovered:
		dragPiece = hovered.get_parent()
		dragOffset = dragPiece.global_position	-get_global_mouse_position()
	if dragPiece:
		dragPiece.global_position = get_global_mouse_position()+dragOffset
	if Input.is_action_just_released("left_click"):
		dragPiece=null
