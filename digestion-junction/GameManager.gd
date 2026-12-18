extends Node

var unlocked_levels = [null, true]
var played_levels = [null, false]
var score = 0

func _ready() -> void:
	for i in 4:
		unlocked_levels.append(false)
		played_levels.append(false)


#list of canvas layers
# layer 7 - Tutorial system
# layer 6 - guidebook
