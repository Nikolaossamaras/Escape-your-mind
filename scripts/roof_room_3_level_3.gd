extends Node2D
var startposx = 0
var startposy = 0
@onready var AREAPATHS = [
	"key/key/Area2D"
]

func _ready() -> void:
	$key2.visible=false
	take_checkpoints()
	for path in AREAPATHS:
		var area:Area2D = get_node(path)
		area.mouse_entered.connect(enter.bind(area))
		area.mouse_exited.connect(exit.bind(area))
	
var hovered = null
var dragpiece = null
var dragoffset = Vector2.ZERO

func enter(area):
	hovered = area
	
func exit(area):
	if hovered == area:
		hovered = null
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("back"):
		get_tree().change_scene_to_file("res://scenes/level_3.tscn")
	if Input.is_action_just_pressed("left_click") and hovered:
		dragpiece = hovered.get_parent().get_parent()
		dragoffset = dragpiece.global_position - get_global_mouse_position()
	if Input.is_action_just_released("left_click"):
		dragpiece = null
	if dragpiece:
		dragpiece.global_position = get_global_mouse_position() +dragoffset
func _on_not_allowed_area_body_entered(body: Node2D) -> void:
	dragpiece = null
	$key.position = check_point_pos


func _on_win_body_entered(body: Node2D) -> void:
	Global.key_room3_level3 = true
	$key.visible = false
	$key2.visible=true
	$AnimationPlayer.play("win")
	await $AnimationPlayer.animation_finished
	Global.hint_number_level3 =6
	get_tree().change_scene_to_file("res://scenes/level_3.tscn")
	
var check_point_pos
func take_checkpoints():
	while true:
		check_point_pos= $key.global_position
		print($key.global_position)
		await get_tree().create_timer(6.0).timeout
