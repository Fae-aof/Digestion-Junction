extends Node2D

@onready var top_left: Marker2D = $Top_Left
@onready var bottom_right: Marker2D = $Bottom_Right
@onready var milk_marker: Marker2D = $"Milk Marker"

@onready var casein = preload("res://Nutrients/Casein.tscn")
@onready var lactose = preload("res://Nutrients/Lactose.tscn")
@onready var plop = preload("res://plop.tscn")

var nutrient_scene
var x
var y
var milk_pos

var mucus_added = false

@export var limit = 8

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	x = bottom_right.position.x
	y = bottom_right.position.y
	milk_pos = milk_marker.position
	bottom_right.queue_free()
	top_left.queue_free()
	milk_marker.queue_free()

func spawn_nutrients(scene : PackedScene):
	for i in limit:
		var plip = plop.instantiate()
		get_parent().add_child(plip)
		var nutrient = scene.instantiate()
		nutrient.global_position = Vector2(randf_range(-x, x), randf_range(-y, y))
		if mucus_added:
			nutrient.soft = true
		add_child(nutrient)
		await get_tree().create_timer(0.1).timeout

func spawn_milk():
	for i in limit:
		var nutrient = lactose.instantiate()
		nutrient.global_position = milk_pos + Vector2(randf_range(-15, 15), randf_range(-5, 5))
		if mucus_added:
			nutrient.soft = true
		add_child(nutrient)
		await get_tree().create_timer(0.1).timeout

func spawn_casein():
	await get_tree().create_timer(1.5).timeout
	for i in limit:
		var nutrient = casein.instantiate()
		nutrient.global_position = milk_pos + Vector2(randf_range(-15, 15), randf_range(-5, 5))
		if mucus_added:
			nutrient.soft = true
		add_child(nutrient)
		await get_tree().create_timer(randf_range(0.1, 0.8)).timeout
