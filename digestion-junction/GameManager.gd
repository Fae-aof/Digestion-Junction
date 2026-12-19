extends Node

var unlocked_levels = [null, true]
var played_levels = [null, false]
var score = 0

@onready var plop_sound: AudioStreamPlayer2D = $"Plop sound"

func _ready() -> void:
	for i in 4:
		unlocked_levels.append(false)
		played_levels.append(false)

func plop():
	plop_sound.pitch_scale = randf_range(0.5, 2)
	plop_sound.volume_db = randf_range(0, 1.7)
	plop_sound.play()


#list of canvas layers
# layer 7 - Tutorial system
# layer 6 - guidebook
