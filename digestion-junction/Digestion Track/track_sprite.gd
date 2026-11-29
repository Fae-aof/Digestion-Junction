extends Node2D

@export var highlight_dict : Dictionary[String, Texture2D]
@onready var highlight: Sprite2D = $Highlight
@onready var small_highlight: Sprite2D = $Small_highlight


func update_highlight(key : String):
	if key == "Small Intestine":
		highlight.z_index = 4
	elif key == "Stomach":
		highlight.z_index = 1
	else:
		highlight.z_index = 0
	highlight.show()
	highlight.texture = highlight_dict[key]
	
