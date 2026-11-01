extends Node2D

@onready var AREAPATH =[
	"Wires_black/area2",
	"lock/area1"
]
var hovered = null
func _ready() -> void:
	for path in AREAPATH:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))
		
func enter(area):
	print("enter")
	hovered = area

func exit(area):
	if hovered == area:
		print("exited")
		hovered = null


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")
	if Input.is_action_just_pressed("left_click") and hovered:
		print("hovered works")
		match hovered.name:
			"area1":
				print("area1")
				if Global.key_room3_level3:
					$AnimationPlayer.play("open")
					await $AnimationPlayer.animation_finished
					$lock.visible =false
			"area2":
				print("area2")
				$Wires_black.visible = false
				Global.hint_number_level3 =7 
				Global.wires = true
