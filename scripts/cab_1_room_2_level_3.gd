extends Node2D

const CORRECT_CODE := "1379"  

@onready var labels: Array[Label] = [
	$input_code/Panel/VBoxContainer/character1,
	$input_code/Panel/VBoxContainer/character2,
	$input_code/Panel/VBoxContainer/character3,
	$input_code/Panel/VBoxContainer/character4,
]

@onready var AREAPATHS=[
	"lock/area2",
	"Glasses/area1"
]


var digits := [0, 0, 0, 0]

var hovered = null
func _ready() -> void:
	$Glasses/area1/CollisionShape2D.disabled = true
	for path in AREAPATHS:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))
	_update_labels()

func enter(area):
	hovered = area

func exit(area):
	if hovered ==area:
		hovered = null
	
func _update_labels() -> void:
	for i in 4:
		labels[i].text = str(digits[i])

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")
	if Input.is_action_just_pressed("left_click") and hovered:
		if hovered.get_parent().name =="lock":
			$input_code.visible = true
		elif hovered.get_parent().name == "Glasses":
			print("glasses")
			Global.glasses_level3_room2 = true
			$Glasses.visible=false
			Global.hint_number_level3 =3
func _change_digit(index: int, amount: int) -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	digits[index] = posmod(digits[index] + amount, 10)  
	_update_labels()



func _on_add_1_pressed() -> void: _change_digit(0, 1)
func _on_remove_1_pressed() -> void: _change_digit(0, -1)
func _on_add_2_pressed() -> void: _change_digit(1, 1)
func _on_remove_2_pressed() -> void: _change_digit(1, -1)
func _on_add_3_pressed() -> void: _change_digit(2, 1)
func _on_remove_3_pressed() -> void: _change_digit(2, -1)
func _on_add_4_pressed() -> void: _change_digit(3, 1)
func _on_remove_4_pressed() -> void: _change_digit(3, -1)



func _on_sumbit_pressed() -> void:
	var cur_code := ""
	for d in digits:
		cur_code += str(d)
	print(cur_code)

	if cur_code == CORRECT_CODE:
		$input_code.visible = false
		Global.play_sound("res://assets/music/sfx/unlock.mp3")
		$lock.visible = false
		$Glasses/area1/CollisionShape2D.disabled = false
	else:
		digits = [0, 0, 0, 0]
		_update_labels()


func _on_back_pressed() -> void:
	$input_code.visible = false
