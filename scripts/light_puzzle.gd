extends Node2D

var start = false

@onready var skull_light = $"skull/light 4"
@onready var grave_light =$"grave/light 2"
@onready var book_light = $"book/light 1"
@onready var cross_light = $"cross/light 3"


func _ready() -> void:
	skull_light.color = Color("000000d9")
	grave_light.color =  Color("000000d9")
	book_light.color =  Color("000000d9")
	cross_light.color =  Color("000000d9")
	$Timer.start()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_1.tscn")
	if start:
		$light1.start()
		$light2.start()
		$light3.start()
		$light4.start()
		start = false


func _on_timer_timeout() -> void:
	start = true


func _on_light_4_timeout() -> void:
	skull_light.color = Color("2f6900d9")


func _on_light_3_timeout() -> void:
	cross_light.color = Color("2f6900d9")

func _on_light_2_timeout() -> void:
	grave_light.color = Color("2f6900d9")


func _on_light_1_timeout() -> void:
	book_light.color = Color("2f6900d9")
