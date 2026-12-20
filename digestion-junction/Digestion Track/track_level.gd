extends CanvasLayer

@onready var solution_maker: CanvasLayer = $"Solution Maker"
@onready var camera: Camera2D = $Camera2D
@onready var mixed_scene = preload("res://Solution Making/mixed_solution.tscn")
@onready var part_label: Label = $"Part Label"
@onready var track: Node2D = $"Track Spot/Track"
@onready var score: Label = $Score
@onready var components: GridContainer = $Answers2/MarginContainer/Components


var at_lab = false
var moving = false

@onready var prompt_title: Label = $"Prompts/MarginContainer/VBoxContainer/Prompt Title"
@onready var prompt_desc: Label = $"Prompts/MarginContainer/VBoxContainer/Prompt Desc"
var labels

var y_coords = [0, 450, 315]
var y_mrk = 0

var answers
var correct = []
var done_count = 0

var not_moving = true

var sections = 0
@export var track_resource : track_list
var titles 
var guide 
var locations

#Peristalsis
var peri_startable = false
var peri_ongoing = false
@onready var but_mark2: Marker2D = $"Game Panel/Marker2D"
@onready var but_mark: Marker2D = $"Game Panel/Marker2D2"
@onready var button: Button = $"Game Panel/Button"
@onready var game_panel: Panel = $"Game Panel"

#guide
@onready var guidebook: CanvasLayer = $"Solution Maker/Guidebook"


func _process(delta: float) -> void:
	score.text = "Score: " + str(track.score)
	if sections > 0 and peri_startable:
		game_panel.show()
		peri_startable = false
	if peri_ongoing and track.bit_count < 4:
		sections += 1
		update_prompt()
		game_panel.hide()
		track.decay = 35
		peri_ongoing = false
	
func _ready() -> void:
	titles = track_resource.goal_titles
	guide = track_resource.goal_desc
	locations = track_resource.location
	labels = components.get_children()
	solution_maker.fix()
	answers = track.current_ans
	track.score -= 150
	update_prompt()
	update_labels()
	track.connect("peri_start", peri_start)

func update_prompt():
	if sections <= 6:
		track.score += 150
		prompt_title.text = titles[sections]
		prompt_desc.text = guide[sections]
		track.update_hl(locations[sections])

func _on_to_track_pressed() -> void:
	if at_lab and !moving:
		moving = true
		update_labels()
		var tween = create_tween()
		tween.tween_property(camera, "global_position", camera.global_position + Vector2(1280, 0), 0.4)
		at_lab = false
		await get_tree().create_timer(0.4).timeout
		moving = false
	

func _on_to_lab_pressed() -> void:
	if !at_lab and !moving:
		moving = true
		var tween = create_tween()
		tween.tween_property(camera, "global_position", camera.global_position - Vector2(1280, 0), 0.4)
		at_lab = true
		await get_tree().create_timer(0.4).timeout
		moving = false

func _on_pour_solution_pressed() -> void:
	var incorrect = solution_maker.beaker.components.duplicate()
	for i in solution_maker.beaker.components:
		if answers.has(i):
			incorrect.erase(i)
			if !correct.has(i):
				correct.append(i)
				done_count += 1
	for i in labels:
		if correct.has(i.text):
			i.add_theme_color_override("font_color", Color("196b00"))
		else:
			i.add_theme_color_override("font_color", Color("8b0000"))
	if done_count == answers.size() and incorrect == []:
		success()
		answers = track.current_ans
		correct = []
		done_count = 0
	
func success():
	track.area_complete()
	sections += 1
	update_prompt()


func _on_up_pressed() -> void:
	if not_moving and y_mrk > 0:
		not_moving = false
		var dist = y_coords[y_mrk]
		var moving_nodes = get_tree().get_nodes_in_group("movable")
		for i in moving_nodes:
			var tween = create_tween()
			tween.tween_property(i, "global_position", i.global_position - Vector2(0, dist), 0.3)
		solution_maker.offset -= Vector2(0, dist)
		await get_tree().create_timer(0.3).timeout
		not_moving = true
		y_mrk -= 1

func _on_down_pressed() -> void:
	if not_moving and y_mrk < 2:
		not_moving = false
		y_mrk += 1
		var dist = y_coords[y_mrk]
		var moving_nodes = get_tree().get_nodes_in_group("movable")
		for i in moving_nodes:
			var tween = create_tween()
			tween.tween_property(i, "global_position", i.global_position + Vector2(0, dist), 0.3)
		solution_maker.offset += Vector2(0, dist)
		await get_tree().create_timer(0.3).timeout
		not_moving = true


func peri_start():
	sections += 1
	update_prompt()
	peri_startable = true


func _on_guide_button_pressed() -> void:
	guidebook.show()

func _on_close_pressed() -> void:
	guidebook.hide()


func _on_button_pressed() -> void:
	peri_ongoing = true
	button.global_position = Vector2(randf_range(but_mark.global_position.x, but_mark2.global_position.x), randf_range(but_mark.global_position.y, but_mark2.global_position.y))
	track.decay = 1.5

func update_labels():
	labels = []
	var boxes = components.get_children()
	var sprite = solution_maker.beaker.sprites.duplicate()
	for i in solution_maker.beaker.components:
		var box = boxes.pop_front()
		if box == null:
			return
		labels.append(box.get_node("Label2"))
		box.show()
		box.get_node("TextureRect").texture = sprite.pop_front()
		box.get_node("Label2").text = i
	for i in boxes:
		i.hide()



#func update_labels():
	#for i in labels:
		#i.text = ""
		#i.add_theme_color_override("font_color", Color("3c1902"))
	#var count = 0
	#for i in solution_maker.beaker.components:
		#labels[count].text = i
		#count += 1
