extends CharacterBody2D

enum Direction { DOWN, UP, LEFT, RIGHT }

@export var speed = 200.0
@export var direction:Direction = Direction.DOWN

func _ready() -> void:
	$life.start()
func _process(delta: float) -> void:
	if player:
		var dir = (player.global_position - global_position).normalized()
		velocity = dir*speed
		move_and_slide()
	else:
		match direction:
			Direction.DOWN:
				velocity = Vector2.DOWN *speed
				$AnimatedSprite2D.play("down")
			Direction.RIGHT:
				velocity = Vector2.RIGHT *speed
				$AnimatedSprite2D.play("down")
			Direction.LEFT:
				velocity = Vector2.LEFT *speed
				$AnimatedSprite2D.play("down")
			Direction.UP:
				velocity = Vector2.UP *speed
				$AnimatedSprite2D.play("up")
		move_and_slide()
		


var player = null
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player=body


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		if player==body:
			player = null


func _on_death_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		get_tree().change_scene_to_file("res://scenes/dead_level_3.tscn")  # change to the level3 one


func _on_life_timeout() -> void:
	self.queue_free()
