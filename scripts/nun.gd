extends CharacterBody2D

enum Direction { DOWN, UP, LEFT, RIGHT }

@export var speed := 300.0
@export var direction: Direction = Direction.DOWN

var player_ref: Node2D = null

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	$life.start()

func _physics_process(_delta: float) -> void:
	if player_ref:
		var dir := (player_ref.global_position - global_position).normalized()
		velocity = dir * speed
	else:
		velocity = _get_direction_vector() * speed
	move_and_slide()
	_update_animation()

func _update_animation() -> void:
	if velocity == Vector2.ZERO:
		sprite.stop()
		return

	var anim := ""
	if abs(velocity.y) >= abs(velocity.x):
		anim = "down" if velocity.y > 0 else "up"
	else:
		# Use "left"/"right" if you add them later, otherwise fall back to up/down
		anim = "right" if velocity.x > 0 else "left"
		if not sprite.sprite_frames.has_animation(anim):
			anim = "down"

	if sprite.animation != anim or not sprite.is_playing():
		sprite.play(anim)

func _get_direction_vector() -> Vector2:
	match direction:
		Direction.DOWN:
			return Vector2.DOWN
		Direction.UP:
			return Vector2.UP
		Direction.LEFT:
			return Vector2.LEFT
		Direction.RIGHT:
			return Vector2.RIGHT
	return Vector2.ZERO

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_ref = body

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player_ref:
		player_ref = null

func _on_death_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		get_tree().change_scene_to_file("res://characters/jumpscare.tscn")
		print("dead")

func _on_life_timeout() -> void:
	queue_free()
