extends Node2D

@onready var text = $text

var page = 1


func _process(delta: float) -> void:
	if page ==1:
		$next.visible =false
		text.text = "It was a bright night when\n Em 1ly , went out for a \nwalk with her dog Plut0.\nPluto was a GooD doggy\nbut that night he wasn't\nlistening to emily."
	elif page ==2:
		$next.visible =true
		$previous.visible =true
		text.text ="At first Emily did not\n notice anything\nBut out of nowhere\nshe saw 7illi but \nsomething was strange\n it looked like his eyes \n were......"
	elif page ==3:
		$next.visible =true
		$previous.visible =true
		text.text=".......... It wasn't Fillip\n only his cold dead\n body and next to\n it was standing a siluate\nEmily was afraid\nShe wasnted to run\n but she couldn't find\nPluto"
	elif page ==4:
		$next.visible =true
		$previous.visible =true
		text.text="PLuto had disapeared\n but a something like\n werewolf had appeared\n he's name was Al3x\nEmily was in pure horror\n The siluate had \ncome near to her"
	elif page ==5:
		$next.visible =true
		$previous.visible =true
		text.text= "\nIt asked:'What is your name \n, i am 9eter your friend!'"
	elif page ==6:
		$next.visible =true
		$previous.visible =false
		text.text="Emily was so afraid\n that she couldn't asnwer\n to him. Which\n leaded to peter being\n angry and he was about to\n kill her but then\n like a fallen angel Alex\nappeared and  defeated Peter"

	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_2.tscn")

func _on_next_pressed() -> void:
	page-=1


func _on_previous_pressed() -> void:
	page+=1
