extends CharacterBody2D

const SPEED = 300.0
func player():
	pass
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var limit_right_offset = 880
@export var limit_top_offset = 0
@export var limit_left_offset = 0
@export var limit_bottom_offset = 700
func _ready() -> void:
	$Camera2D.limit_right = limit_right_offset
	$Camera2D.limit_top = limit_top_offset
	$Camera2D.limit_left = limit_left_offset
	$Camera2D.limit_bottom = limit_bottom_offset
func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	velocity = direction * SPEED

	if direction.x != 0:	
		sprite.flip_h = direction.x < 0
		sprite.play("side")
		Global.play_sound("res://assets/music/sfx/footstep2.mp3")	
	elif direction.y < 0:
		Global.play_sound("res://assets/music/sfx/footstep2.mp3")	
		sprite.play("up")
	elif direction.y > 0:
		Global.play_sound("res://assets/music/sfx/footstep2.mp3")	
		sprite.play("down")
	else:
		sprite.stop()
	
	move_and_slide()
