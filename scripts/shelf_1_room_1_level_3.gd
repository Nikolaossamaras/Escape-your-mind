extends Node2D

@onready var AREAPATHS=[
	"interactions/flower",
	"interactions/car",
	"interactions/pillar",
	"interactions/boat",
	"interactions/sword",
	"interactions/water",
	"interactions/donut"
]
@onready var b_label = $back_text/back_text_label
var b_text ="strawberry"
var hovered:Area2D = null

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")
	if Input.is_action_just_pressed("action") and $back_text.visible:
		$back_text.visible = false
	if Input.is_action_just_pressed("left_click") and hovered:
		Global.hint_number_level3 =2
		match hovered.name:
			"flower":b_text="water"
			"car":b_text="grape"
			"pillar":b_text="lemon"
			"boat":b_text="grape"
			"sword":b_text="strawberry"
			"water":b_text="water"
			"donut":b_text="lemon"
		b_label.text=b_text
		$back_text.visible = true
func _ready() -> void:
	$back_text.visible = false
	for path in AREAPATHS:
		var area: Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area)) 
		area.mouse_exited.connect(exit.bind(area))

func exit(area):
	if hovered ==area:
		hovered = null

func enter(area):
	hovered = area
