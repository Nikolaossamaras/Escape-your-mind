extends Node2D

const AREAPATHS = ["red1", "red2", "black1", "black2"]

var hovered: Node = null
var pressed := {}  # tracks which areas have been clicked

func _ready() -> void:
	for path in AREAPATHS:
		var area = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))

func enter(area) -> void:
	hovered = area

func exit(area) -> void:
	if hovered == area:
		hovered = null
func _process(delta: float) -> void:
	if $black_wire.visible ==true and $red_wire.visible == true:
		Global.generator_com = true
		Global.hint_number_level3 =8
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click") and hovered:
		if Global.wires:
			pressed[hovered.name] = true
			check_wires()
	if event.is_action_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")

func check_wires() -> void:
	if pressed.has("red1") and pressed.has("red2"):
		$red_wire.visible = true
	if pressed.has("black1") and pressed.has("black2"):
		$black_wire.visible = true
