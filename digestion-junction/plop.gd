extends AudioStreamPlayer2D

var low = false

func _ready() -> void:
	if low:
		pitch_scale = randf_range(0.5, 0.7)
		volume_db = randf_range(-0.5, 0.1)
	else:
		pitch_scale = randf_range(0.5, 2)
		volume_db = randf_range(0, 1.4)

func _on_finished() -> void:
	queue_free()
