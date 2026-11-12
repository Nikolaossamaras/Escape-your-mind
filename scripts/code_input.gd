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
	1: "1379", #code for door1
	2: "6327", #code for door2
	4: "7374", #code for door4
	5: "1039",
	6: "8617",
	7: "2987",
	8: "8976",
	9: "3142",
	10:"8976",
	11:"9954",
	12:"3030"
}
var correct_code

func _physics_process(delta: float) -> void:
	char1L.text=str(char1)
	char2L.text=str(char2)
	char3L.text=str(char3)
	char4L.text=str(char4)

func _ready():
	if Global.intrcab3:
		Global.intrcab3=false
		door=10
		print("test10")
	if Global.intrDoor1:
		Global.intrDoor1 = false
		door = 1
		print("test1")
	elif Global.intrDoor2:
		Global.intrDoor2 = false
		door = 2
		print("test2")
	elif Global.intrDoor4:
		Global.intrDoor4 = false
		door = 4
		print("test4")
	elif Global.intrDoor5:
		Global.intrDoor5=false
		door = 5
		print("test5")
	elif Global.intrDoor6:
		Global.intrDoor6=false
		door = 6
		print("test6")
	elif Global.intrDoor7:
		Global.intrDoor7=false
		door = 7
		print("test7")
	elif Global.intrDoor8:
		Global.intrDoor8=false
		door = 8
		print("test8")
	elif Global.intrDoor9:
		Global.intrDoor9=false
		
		door = 11
		print("test8")
	elif Global.intrDoor10:
		Global.intrDoor10=false
		door = 12
		print("test8")
	if Global.intrcab2:
		Global.intrcab2=false
		door=9
		print("test8")

	correct_code = listOfCodes[door]
	print(correct_code)


func _on_remove_4_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char4 == 0:
		char4=9
	else:
		char4-=1
func _on_add_4_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char4 == 9:
		char4=0
	else:
		char4+=1


func _on_remove_3_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char3 == 0:
		char3=9
	else:
		char3-=1


func _on_add_3_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char3 == 9:
		char3=0
	else:
		char3+=1


func _on_remove_2_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char2 == 0:
		char2=9
	else:
		char2-=1


func _on_add_2_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char2 == 9:
		char2=0
	else:
		char2+=1


func _on_add_1_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char1 == 9:
		char1=0
	else:
		char1+=1


func _on_remove_1_pressed() -> void:
	Global.play_sound("res://assets/music/sfx/mechanism.mp3")
	if char1 == 0:
		char1=9
	else:
		char1-=1

var cur_code 
func _on_sumbit_pressed() -> void:
	cur_code = str(char1)+str(char2)+str(char3)+str(char4)
	print(cur_code)
	if cur_code == str(correct_code):
		if door == 1 or 2 or 3 or 4:
			Global.play_sound("res://assets/music/sfx/unlock.mp3")
		match door: #opened check
			1:
				Global.Door1state="opened"
				Global.hint_number_level1=2
			2:
				Global.Door2state="opened"
				Global.hint_number_level1=4
			3:
				Global.Door3state="opened"
				Global.hint_number_level1=7
			4:Global.Door4state="opened"
			5:
				Global.Door5state="opened"
				Global.hint_number_level2 =3
			6:
				Global.Door6state="opened"
				Global.hint_number_level2 =4
			7:
				Global.Door7state="opened"
				Global.hint_number_level2 =5
			8:Global.Door8state="opened"
			9:
				Global.cab2state="opened"
				Global.hint_number_level2 =2
			10:
				Global.cab3state="opened"
				Global.hint_number_level2 =6
			11:
				Global.Door9state="opened"
				Global.hint_number_level3 =3
				Global.spawn_ghost = 1
			12:
				Global.Door10state="opened"
				Global.hint_number_level3 =5
				Global.spawn_ghost = 2
		match door:
			1:Global.spawnnun1 = true
			2:Global.spawnnun2 = true
			3:pass
			4:Global.spawnnun5 = true
			5:Global.spawnMonkey3 = true
			6:Global.spawnMonkey1 = true
	if door == 9 or door == 10:
		if door == 9 and Global.cab2state == "opened": 
			Global.cab2state = "closed"
			get_tree().change_scene_to_file("res://cab_2_puzzle.tscn")
		else: 
			Global.cab3state = "closed"
			get_tree().change_scene_to_file("res://scenes/statues_collect_level_2.tscn")
		return

	match Global.cur_level: #change levels after sumbit
		1: get_tree().change_scene_to_file("res://scenes/level_1.tscn")
		2: get_tree().change_scene_to_file("res://scenes/level_2.tscn")
		3: get_tree().change_scene_to_file("res://scenes/level_3.tscn")


func _on_back_pressed() -> void:
	match Global.cur_level: #after back
		1: get_tree().change_scene_to_file("res://scenes/level_1.tscn")
		2: get_tree().change_scene_to_file("res://scenes/level_2.tscn")
		3: get_tree().change_scene_to_file("res://scenes/level_3.tscn")
