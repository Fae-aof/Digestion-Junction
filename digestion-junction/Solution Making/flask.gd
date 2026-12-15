extends Control

@onready var button: Button = $Button
@onready var flask_label: TextEdit = $Flask_Label
@onready var checkmark: Sprite2D = $Check

@onready var correct_stylebox = preload("res://Styleboxes/Text Input Correct.tres")
@onready var incorrect_stylebox = preload("res://Styleboxes/Text Input Incorrect.tres")
@onready var incorrect_flash_stylebox = preload("res://Styleboxes/Text Input Incorrect Dark.tres")

@export var solution : String
@export var colour : String

var correct = false
var incorrect = false
var past_answer = ""

signal add_solution(solution_name : String)

func _on_button_pressed() -> void:
	add_solution.emit(solution, colour)
	button.disabled = true

func reset():
	button.disabled = false

func check():
	if flask_label.text == solution:
		correct = true
		flask_label.add_theme_stylebox_override("normal", correct_stylebox)
		flask_label.editable = false
		checkmark.show()
	elif flask_label.text != "" and flask_label.text != past_answer :
		incorrect = true
		flask_label.add_theme_stylebox_override("normal", incorrect_flash_stylebox)
		await get_tree().create_timer(0.3).timeout
		flask_label.add_theme_stylebox_override("normal", incorrect_stylebox)
		past_answer = flask_label.text 
	else: 
		incorrect = false
		flask_label.add_theme_stylebox_override("normal", incorrect_flash_stylebox)
		await get_tree().create_timer(0.3).timeout
		flask_label.add_theme_stylebox_override("normal", incorrect_stylebox)
