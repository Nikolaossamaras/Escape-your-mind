extends Node2D

@onready var AREAPATHS =[
	"statue1/area1",
	"statue2/area2",
	"statue3/area3",
	"statue4/area4"
]
var hovered:Area2D = null
var collected = 0

func _ready() -> void:
	for path in AREAPATHS:
		var area:Area2D =  get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))

		
func _process(delta:float) -> void:
	if collected == 4:
		Global.collected_statues_level2_all = true
		await get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file("res://scenes/level_2.tscn")
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_2.tscn")
	if Input.is_action_just_pressed("left_click") and hovered != null:
		collected +=1
		hovered.get_parent().visible = false
		print(collected)
		
func exit(area: Area2D) -> void:
	print("exited")
	if hovered == area:
		hovered = null

func enter(area: Area2D) -> void:
	print("enter")
	hovered = area

		
		
