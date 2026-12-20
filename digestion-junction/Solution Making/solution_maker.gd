extends CanvasLayer

@export var level : int
@onready var score_label: Label = $"Score Label"
var score = 0
var mistakes = 0

@onready var flask_parent: GridContainer = $Flasks
@onready var universal_indicator: Area2D = $"Universal Indicator"
@onready var pH_button: Button = $"pH button"
@onready var next_level: Button = $"Next Level"
@onready var flask_scene = preload("res://Solution Making/flask.tscn")

@onready var lactose_scene = preload("res://Nutrients/Lactose.tscn")
@onready var casein_scene = preload("res://Nutrients/Casein.tscn")
@onready var milk_marker: Marker2D = $Milk/Marker2D

@export var level_scene : String
@export var solutions_list: solution_list
@export var sprites_list: sprite_list
@export var flask_count : int

@export var cheats = false
@export var disable_pH = false
@export var disable_milk = true
@export var disable_bact = true
@export var disable_check = false
@onready var check: Button = $Check
@onready var milk: Button = $Milk
@onready var bacteria_button: Button = $"Bacteria button"

var flasks

@onready var beaker_parent: Node2D = $"Beaker Parent"
var beakers
var beaker
var beaker_num = 0

var pH_solutions_dict = {"hydrochloric acid": 2, "sodium hydrogen carbonate": 8, "water" : 7}

@onready var pouring_sound: AudioStreamPlayer2D = $"Pouring sound"
@onready var correct_sound: AudioStreamPlayer2D = $"Correct sound"
@onready var wrong_sound: AudioStreamPlayer2D = $"Wrong sound"
@onready var complete_sound: AudioStreamPlayer2D = $"Complete sound"

@onready var water_sprite = preload("res://Sprites/flasks/water.png")
@onready var milk_sprite = preload("res://Sprites/flasks/milk.png")


func _ready() -> void:
	beakers = beaker_parent.get_children()
	beaker = beakers[beaker_num]
	beaker.show()
	if disable_milk:
		milk.hide()
	if disable_bact:
		bacteria_button.hide()
	if disable_pH:
		universal_indicator.hide()
		pH_button.hide()
	if disable_check:
		check.hide()
		score_label.hide()
		$Cheat.hide()
	for i in flask_count:
		var new_flask = flask_scene.instantiate()
		flask_parent.add_child(new_flask)
	solutions_list.names.shuffle()
	sprites_list.numbers.shuffle()
	flasks = flask_parent.get_children()
	var count = 0
	for i in flasks:
		var random_count = sprites_list.numbers[count]
		i.connect("add_solution", flask_pressed)
		i.solution = solutions_list.names[count]
		var flask_sprite = i.get_node("Button")
		flask_sprite.icon = sprites_list.sprites[random_count]
		i.colour = sprites_list.colours[random_count]
		var flask_label = i.get_node("Flask_Label")
		if cheats:
			flask_label.text = solutions_list.names[count]
		count += 1

func _on_drain_pressed() -> void:
	beaker.drain()
	for i in flasks:
		i.reset()
	beaker.pH = null
	beaker.mucus_gone()

func _on_reset_pressed() -> void:
	beaker.reset()
	for i in $Casein.get_children():
		i.queue_free()

func flask_pressed(solution_name : String, colour : String, sprite : Texture):
	beaker.add_solution(solution_name, colour, sprite)
	if pH_solutions_dict.has(solution_name):
		beaker.change_pH(pH_solutions_dict[solution_name])
	elif beaker.pH == null:
		beaker.pH = 7

func _on_p_h_button_pressed() -> void:
	if beaker.pH != null:
		universal_indicator.move_down(beaker.pH)
	else:
		universal_indicator.move()

func _on_check_pressed() -> void:
	var new_score = 0
	var all_check = []
	for i in flasks:
		i.check()
		all_check.append(i.correct)
		if i.correct:
			new_score += 100
		elif i.incorrect:
			mistakes += 1
	if new_score - mistakes * 15 > score:
		correct_sound.play()
	elif new_score - mistakes * 15  < score:
		wrong_sound.play()
	score = new_score - mistakes * 15
	score_label.text = "Score: " + str(score)
	if !all_check.has(false):
		next_level.show()
		check.hide()
		correct_sound.stop()
		complete_sound.play()
		if GameManager.played_levels[level]:
			GameManager.score += roundi(score * 0.1)
		else:
			GameManager.score += score
		if level + 1 < GameManager.unlocked_levels.size():
			GameManager.unlocked_levels[level + 1] = true
		GameManager.played_levels[level] = true

func fix():
	for i in flasks:
		i.fix()

func _on_next_level_pressed() -> void:
	get_tree().change_scene_to_file(level_scene)

func _on_water_pressed() -> void:
	pouring_sound.pitch_scale = randf_range(0.6, 2)
	pouring_sound.volume_db = randf_range(0, 2)
	pouring_sound.play()
	beaker.add_solution("water", "7cb8fb48", water_sprite)
	beaker.change_pH(7)
	
func _on_milk_pressed() -> void:
	pouring_sound.pitch_scale = randf_range(0.6, 2)
	pouring_sound.volume_db = randf_range(0, 2)
	pouring_sound.play()
	beaker.add_solution("milk", "ffffff70", milk_sprite)
	beaker.change_pH(7)
	beaker.milk_added()

func update_flasks():
	for i in flasks:
		if beaker.components.has(i.solution):
			i.button.disabled = true
		else:
			i.button.disabled = false


func _on_starch_button_pressed() -> void:
	beaker.spawn_starch()

func _on_protein_button_pressed() -> void:
	beaker.spawn_protein()

func _on_fats_button_pressed() -> void:
	beaker.spawn_fats()

func _on_bacteria_button_pressed() -> void:
	beaker.spawn_bacteria()

func _on_prev_beaker_pressed() -> void:
	beaker.hide()
	beaker.process_mode = PROCESS_MODE_DISABLED
	beaker_num -= 1
	if beaker_num < 0:
		beaker_num = beakers.size() - 1
	beaker = beakers[beaker_num]
	beaker.process_mode = PROCESS_MODE_INHERIT
	beaker.show()
	update_flasks()

func _on_next_beaker_pressed() -> void:
	beaker.hide()
	beaker.process_mode = PROCESS_MODE_DISABLED
	beaker_num += 1
	if beaker_num >= beakers.size():
		beaker_num = 0
	beaker = beakers[beaker_num]
	beaker.process_mode = PROCESS_MODE_INHERIT
	beaker.show()
	update_flasks()


func _on_cheat_pressed() -> void:
	for i in flasks:
		i.flask_label.text = i.solution
