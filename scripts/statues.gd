extends  Node2D

@onready var AREAPATHS = [
	"statue1/area1",
	"statue2/area2",
	"statue3/area3"
	
]

var hovered_area: Area2D = null

func _ready() -> void:
	for path in AREAPATHS:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))
		print(area)
	print("setup")


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_1.tscn")
	if Input.is_action_just_pressed("left_click") and  hovered_area:
		Global.statues_collected+=1
		hovered_area.get_parent().visible = false
		print("clicked")
		print(Global.statues_collected)
	if Global.statues_collected == 3:
		Global.hint_number_level1=9
		$statue1.visible = false
		$statue2.visible = false
		$statue3.visible = false
	
func enter(area: Area2D) -> void:
	print("enter")
	hovered_area = area

func exit(area: Area2D) -> void:
	print("exit")
	if hovered_area == area:
		hovered_area = null
