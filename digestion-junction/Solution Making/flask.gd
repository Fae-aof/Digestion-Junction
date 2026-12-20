extends Control

@onready var pouring_sound: AudioStreamPlayer2D = $"Pouring sound"

@onready var button: Button = $Button
@onready var flask_label: TextEdit = $Flask_Label
@onready var checkmark: Sprite2D = $Check

@onready var incorrect_stylebox = preload("res://Styleboxes/Text Input Incorrect.tres")
@onready var incorrect_flash_stylebox = preload("res://Styleboxes/Text Input Incorrect Dark.tres")

@export var solution : String
@export var colour : String

var input = ""
var correct = false
var incorrect = false
var past_answer = ""

signal add_solution(solution_name : String)

func _on_button_pressed() -> void:
	pouring_sound.pitch_scale = randf_range(0.6, 2)
	pouring_sound.volume_db = randf_range(4, 5.5)
	pouring_sound.play()
	add_solution.emit(solution, colour)
	button.disabled = true

func reset():
	button.disabled = false

func check():
	input = flask_label.text.to_lower()
	if input == solution:
		correct = true
		flask_label.editable = false
		checkmark.show()
	elif input != "" and input != past_answer :
		incorrect = true
		flask_label.add_theme_stylebox_override("normal", incorrect_flash_stylebox)
		await get_tree().create_timer(0.3).timeout
		flask_label.add_theme_stylebox_override("normal", incorrect_stylebox)
		past_answer = input
	else: 
		incorrect = false
		flask_label.add_theme_stylebox_override("normal", incorrect_flash_stylebox)
		await get_tree().create_timer(0.3).timeout
		flask_label.add_theme_stylebox_override("normal", incorrect_stylebox)

func fix():
	input = flask_label.text.to_lower()
	if input == solution:
		correct = true
		flask_label.editable = false
	elif input != "" and input != past_answer :
		incorrect = true
		flask_label.add_theme_stylebox_override("normal", incorrect_flash_stylebox)
		await get_tree().create_timer(0.3).timeout
		flask_label.add_theme_stylebox_override("normal", incorrect_stylebox)
		past_answer = input
	else: 
		incorrect = false
		flask_label.add_theme_stylebox_override("normal", incorrect_flash_stylebox)
		await get_tree().create_timer(0.3).timeout
		flask_label.add_theme_stylebox_override("normal", incorrect_stylebox)
