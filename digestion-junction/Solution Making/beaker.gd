extends Node2D

@onready var solution_marker: Marker2D = $"Solution Marker"
@onready var spawner: Node2D = $Spawner

@onready var solution = preload("res://Solution Making/solution.tscn")
@onready var starch_scene = preload("res://Nutrients/Starch.tscn")
@onready var proteins_scene = preload("res://Nutrients/Protein.tscn")
@onready var fats_scene = preload("res://Nutrients/Fats.tscn")
@onready var bacteria_scene = preload("res://Nutrients/Bacteria.tscn")

@onready var nutrient_script = preload("res://Nutrients/Nutrient.gd")

var components = []
var sprites = []
var caseinogens = 0
var pH = null

func drain():
	var solutions = solution_marker.get_children()
	for i in solutions:
		i.empty()
	components = []
	caseinogens = 0
	sprites = []


func reset():
	var all_molecules = spawner.get_children()
	for i in all_molecules:
		i.queue_free()

func add_solution(solution_name : String, colour : String, sprite : Texture):
	sprites.append(sprite)
	var new_solution = solution.instantiate()
	solution_marker.add_child(new_solution)
	new_solution.position = Vector2(0, 0)
	new_solution.fill_up(solution_name, colour)
	components.append(solution_name)
	if components.has("water") and components.has("mucin"):
		mucus_added()
	if solution_name == "rennin":
		for i in caseinogens:
			spawner.spawn_casein()
		caseinogens = 0

func change_pH(added_pH : int):
	if pH != null:
		pH = (pH + added_pH)/2
	else:
		pH = added_pH

func milk_added():
	spawner.spawn_milk()
	caseinogens += 1
	if components.has("rennin"):
		spawner.spawn_casein()
		caseinogens -= 1

func spawn_starch():
	spawner.spawn_nutrients(starch_scene)

func spawn_protein():
	spawner.spawn_nutrients(proteins_scene)

func spawn_fats():
	spawner.spawn_nutrients(fats_scene)

func spawn_bacteria():
	spawner.spawn_nutrients(bacteria_scene)

func mucus_added():
	var all_molecules = spawner.get_children()
	spawner.mucus_added = true
	for i in all_molecules:
		if i.get_script() == nutrient_script:
			i.soft = true
	
func mucus_gone():
	spawner.mucus_added = false
