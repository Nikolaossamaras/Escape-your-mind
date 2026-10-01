extends Control

@onready var char1L = $CanvasLayer/Panel/VBoxContainer/character1
@onready var char2L = $CanvasLayer/Panel/VBoxContainer/character2
@onready var char3L = $CanvasLayer/Panel/VBoxContainer/character3
@onready var char4L = $CanvasLayer/Panel/VBoxContainer/character4

var char1 = 0
var char2 = 0
var char3 = 0
var char4 = 0

var door = 0

var listOfCodes = {
	1: "1234", #code for door1
	2: "5678", #code for door2
	3: "9012", #code for door3
	4: "3456" #code for door4
}
var correct_code

func _ready():
	if Global.intrDoor1:
		door = 1
		print("test1")
	elif Global.intrDoor2:
		door = 2
		print("test2")
	elif Global.intrDoor3:
		door = 3
		print("test3")
	elif Global.intrDoor4:
		door = 4
		print("test4")

	correct_code = listOfCodes[door]
	print(correct_code)


func _on_remove_4_pressed() -> void:
	if char4 == 0:
		char4=9
	else:
		char4-=1
func _on_add_4_pressed() -> void:
	if char4 == 9:
		char4=0
	else:
		char4+=1


func _on_remove_3_pressed() -> void:
	if char3 == 0:
		char3=9
	else:
		char3-=1


func _on_add_3_pressed() -> void:
	if char3 == 9:
		char3=0
	else:
		char3+=1


func _on_remove_2_pressed() -> void:
	if char2 == 0:
		char2=9
	else:
		char2-=1


func _on_add_2_pressed() -> void:
	if char2 == 9:
		char2=0
	else:
		char2+=1


func _on_add_1_pressed() -> void:
	if char1 == 0:
		char1=9
	else:
		char1-=1


func _on_remove_1_pressed() -> void:
	if char1 == 9:
		char1=0
	else:
		char1+=1
