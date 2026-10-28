extends Sprite2D
var inarea = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("action"):
		if inarea and Global.generator_com :
			self.queue_free()


func _on_use_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):	
		inarea = true
		print(str(inarea))


func _on_use_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		inarea = false
		print(str(inarea))
