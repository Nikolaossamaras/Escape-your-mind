extends Node2D


@onready var darkness = $Darkness
@onready var text = $text
var state = 0
var flicking = false

func _ready():

	if darkness.color == Color("000000d2"):
		for t in text.get_children():
			t.visible = false

func _process(delta: float) -> void:

	if Input.is_action_just_pressed("action") and flicking == false:
		print("Here a canvaslayer should appear with a mini game to make the lights flicker")
		flicking = true
		flick()
		
		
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
	
