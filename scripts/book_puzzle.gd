extends Control

@onready var text = $text

var page = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.text="Yesterday an Angel came\ndown to me bringing\ngod's message\nIt said the following"

func page_selection():
	if page ==1:
		text.text="Yesterday an Angel came\ndown to me bringing\ngod's message\nIt said the following"
		$back.visible =false

		$next.visible = true
	elif page ==2:
		text.text="When the wind blow\nthe demon will come"
		$back.visible = true
		$next.visible = true
	elif page ==3:
		text.text="The sheeps will grow \nHorns The barn will fall\nNO RETURN"
		$back.visible = true
		$next.visible = true	
	elif page ==4:
		text.text="Sullotion will come\n by a nun\n for sure\n worry not,the day\n WONT COME"
		$back.visible = true
		$next.visible = false
	else:
		print("Some kind of error idk whhat")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	page_selection()

func _on_back_pressed() -> void:
	page -=1


func _on_next_pressed() -> void:
	page +=1


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")
