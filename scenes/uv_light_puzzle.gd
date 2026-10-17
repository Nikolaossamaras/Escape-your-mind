extends Node2D


@onready var darkness = $Darkness
@onready var text = $text
var state = 0
var flicking = false

func _ready():
	$gen.visible=false
	if darkness.color == Color("000000d2"):
		for t in text.get_children():
			t.visible = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_2.tscn")
	if cur_cor ==4 and flicking == false:
		$gen.visible=false
		flicking = true
		flick()
	if Input.is_action_just_pressed("action") and flicking == false:
		$gen.visible = true

		
		
	if darkness.color == Color("000000d2"):
		for t in text.get_children():
			t.visible = false		
		
	if darkness.color == Color("6b008ad9"):
		for t in text.get_children():
			t.visible = true

func flick():
	while flicking:
		darkness.color = Color("6b008ad9")
		await get_tree().create_timer(0.2).timeout

		darkness.color = Color("000000d2")
		await get_tree().create_timer(0.2).timeout
	



var cur_cor = 0

func _on_switch_1_toggled(toggled_on: bool) -> void:
	if toggled_on:
		cur_cor +=1
	else:
		cur_cor -=1
	print(cur_cor)


func _on_switch_2_toggled(toggled_on: bool) -> void:
	if toggled_on:
		cur_cor +=1
	else:
		cur_cor -=1
	print(cur_cor)

func _on_switch_3_toggled(toggled_on: bool) -> void:
	if toggled_on:
		cur_cor +=1
	else:
		cur_cor -=1
	print(cur_cor)

func _on_switch_4_toggled(toggled_on: bool) -> void:
	if toggled_on:
		cur_cor +=1
	else:
		cur_cor -=1
	print(cur_cor)
