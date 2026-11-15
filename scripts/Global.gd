extends Node

var intrDoor1 = false
var intrDoor2 = false
var intrDoor3 = false
var intrDoor4 = false
var intrDoor5 =false
var intrDoor6 =false
var intrDoor7 = false
var intrDoor8 =false
var intrDoor9 = false
var intrDoor10 = false
var intrDoor11= false
var cur_level = 0
var spawnnun1 = false
var spawnnun2 = false
var spawnnun3 = false
var spawnnun4 = false
var spawnnun5 = false

var intrcab3 = false
var intrcab2 = false
var cab2state ="closed"
var cab3state ="closed"

var Door1state = "closed"
var Door2state = "closed"
var Door3state = "closed"
var Door4state = "closed"
var Door5state = "closed"
var Door6state = "closed"
var Door7state = "closed"
var Door8state = "closed"
var Door9state = "closed"
var Door10state = "closed"
var Door11state = "closed"
var generator_com = false
var level3_com = false

var cur_statue = null
var cur_correct_statues_level2:int = 0

var statues_place_2 = 0 

var statue1_entered_level2 = false
var statue2_entered_level2 = false
var statue3_entered_level2 = false
var statue4_entered_level2 = false
var statue_scene_that_the_statue_disapearead_statue1 = 0
var statue_scene_that_the_statue_disapearead_statue2 = 0
var statue_scene_that_the_statue_disapearead_statue3 = 0
var statue_scene_that_the_statue_disapearead_statue4 = 0

var collected_statues_level2_all = false
var glasses_level3_room2 = false
var statues_positions_level2 = {
	1:{"x":372,"y":530},
	2:{"x":1008.0,"y":530.0},
	3:{"x":163.0,"y":528.0},
	4:{"x":786.0,"y":528.0}
}
var spawn_ghost = null
var cur_position_level1 = Vector2(765, 625)
var cur_position_level2 = Vector2(258, 595)
var cur_position_level3= Vector2(831,598)
var devil_crest_puzzle_state = false
var hints_available_level3 = 3
var hints_available_level1 = 3
var hints_available_level2 = 3
var hint_number_level3 = 1
var hint_number_level2 = 1
var hint_number_level1 = 1
var wires = false
var statues_collected = 0
var statues_correct = 0
var unlock_crest = false
var level2_com = false
var cross_pressed = 0
var spawnMonkey1 = false
var spawnMonkey2 = false
var spawnMonkey3 = false
var key_room3_level3 = false

var music_player: AudioStreamPlayer

var music_volume := 0.5 # 0.0 to 1.0
var sfx_volume := 0.5   # 0.0 to 1.0

var counter=[0,0,0]

func count(level:int):
	while true:
		if level <1 or level >3:
			return
		await get_tree().create_timer(1.0).timeout
		counter[level -1]+=1

func _ready() -> void:
	pass
var previous_scene: String = ""
func open_pause() -> void:
	previous_scene = get_tree().current_scene.scene_file_path
	if previous_scene == "res://scenes/main.tscn":
		return
	get_tree().change_scene_to_file("res://scenes/pause.tscn")
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		open_pause()
	# Clamp so the value can never leave 0..1, no matter who changes it
	music_volume = clampf(music_volume, 0.0, 1.0)
	sfx_volume = clampf(sfx_volume, 0.0, 1.0)

	if music_player:
		music_player.volume_db = linear_to_db(music_volume)
	for p in get_tree().get_nodes_in_group("sfx"):
		p.volume_db = linear_to_db(sfx_volume)


func play_music(path: String) -> void:
	if music_player and music_player.playing:
		return # don't restart if already playing
	var stream = load(path)
	if stream == null:
		push_warning("Could not load audio: " + path)
		return
	stream.loop = true
	if music_player == null:
		music_player = AudioStreamPlayer.new()
		add_child(music_player)
	music_player.stream = stream
	music_player.volume_db = linear_to_db(music_volume)
	music_player.play()

var play =true
var cur_sfx_player =[]

func play_sound(path: String) -> AudioStreamPlayer:
	if path =="none":
		for sound in cur_sfx_player:
			if is_instance_valid(sound):
				sound.stop()
				sound.queue_free()
				cur_sfx_player.clear()
		return

	# Is this exact sound already playing? If so, leave it alone and let it finish.
	for p in get_tree().get_nodes_in_group("sfx"):
		if p.has_meta("sfx_path") and p.get_meta("sfx_path") == path and p.playing:
			return p
	var stream
	stream = load(path)
	if stream == null:
		push_warning("Could not load audio: " + path)
		return null


	var player := AudioStreamPlayer.new()
	player.stream = stream
	player.volume_db = linear_to_db(sfx_volume)
	player.set_meta("sfx_path", path)
	player.add_to_group("sfx") # so _process keeps its volume updated
	add_child(player)
	player.finished.connect(player.queue_free)
	cur_sfx_player.append(player)

	player.play()

	return player
		

		
	
