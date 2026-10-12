extends Control

@export var light_radius: float = 90.0  
@export var reveal_radius: float = 110.0 
@export var follow_speed: float = 10.0  
@export var fade_speed: float = 5.0      
@export var flicker_amount: float = 0.04 
@export var debug_force_on: bool = false 

const DARKNESS_SHADER := preload("res://shaders/darkness.gdshader")
const REVEAL_SHADER := preload("res://shaders/reveal_text.gdshader")

@onready var note: TextureRect = $note
@onready var darkness: ColorRect = $Darkness
@onready var numbers: Node = $numbers

var strength := 0.0
var light_pos := Vector2.ZERO
var darkness_mat: ShaderMaterial
var text_materials: Array[ShaderMaterial] = []


func _ready() -> void:
	darkness_mat = ShaderMaterial.new()
	darkness_mat.shader = DARKNESS_SHADER
	darkness.material = darkness_mat
	darkness.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fit_darkness()

	for child in numbers.get_children():
		var item := child as CanvasItem
		if item:
			var mat := ShaderMaterial.new()
			mat.shader = REVEAL_SHADER
			item.use_parent_material = false
			item.material = mat
			text_materials.append(mat)


	_apply_shader_params()


func _fit_darkness() -> void:
	darkness.global_position = note.global_position
	darkness.size = note.size * note.scale


func _process(delta: float) -> void:
	if Input.is_action_pressed("back"):		
		get_tree().change_scene_to_file("res://scenes/level_1.tscn")
	_fit_darkness()

	var mouse := get_global_mouse_position()
	var zone := Rect2(darkness.global_position, darkness.size)
	var active := (zone.has_point(mouse) and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT)) or debug_force_on

	if active and strength < 0.01:
		light_pos = mouse

	strength = move_toward(strength, 1.0 if active else 0.0, fade_speed * delta)
	light_pos = light_pos.lerp(mouse, 1.0 - exp(-follow_speed * delta))

	_apply_shader_params()


func _apply_shader_params() -> void:
	var t := Time.get_ticks_msec() / 1000.0
	var flick := 1.0 + flicker_amount * (sin(t * 13.0) * 0.6 + sin(t * 31.0 + 1.7) * 0.4)
	var s := smoothstep(0.0, 1.0, strength)

	darkness_mat.set_shader_parameter("light_pos", light_pos)
	darkness_mat.set_shader_parameter("light_radius", light_radius * flick)
	darkness_mat.set_shader_parameter("strength", s)

	for mat in text_materials:
		mat.set_shader_parameter("light_pos", light_pos)
		mat.set_shader_parameter("reveal_radius", reveal_radius * flick)
		mat.set_shader_parameter("strength", s)
