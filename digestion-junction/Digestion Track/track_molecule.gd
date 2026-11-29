extends RigidBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var bit_scene = preload("res://Digestion Track/Bit Molecule.tscn")

var too_big = true
var bites_cap = 4
var breaking = false


func shrink():
	if breaking and !is_queued_for_deletion():
		return
	if bites_cap > 0:
		var random = randi_range(1, 9)
		if random > 7:
			breakdown()
		else: 
			bites_cap -= 1
	else:
		breakdown()

func breakdown():
	breaking = true
	var pos = global_position
	for i in randi_range(2, 3):
		var new_pos = global_position + Vector2(randf_range(-10, 10), randf_range(-8, 0))
		call_deferred("spawn_bit", new_pos)
	queue_free()
	
func spawn_bit(pos : Vector2):
	var mol = bit_scene.instantiate()
	mol.position = get_parent().to_local(pos)
	get_parent().add_child(mol)
	



	#if bites_cap > 0:
		#var random = randi_range(1, 9)
		#if random > 7:
			#var scl = randf_range(0.12, 0.16)
			#animation.scale = Vector2(scl, scl)
			#collision.scale = Vector2(scl, scl)
			#bites_cap = -5
			#set_collision_layer_value(2, false)
			#set_collision_mask_value(2, false)
			#apply_force(Vector2(10, 2))
		#else:
			#bites_cap -= 1
	#elif bites_cap == -5:
		#pass
	#else:
			#var scl = randf_range(0.12, 0.16)
			#animation.scale = Vector2(scl, scl)
			#collision.scale = Vector2(scl, scl)
			#bites_cap = -5
			#set_collision_layer_value(2, false)
			#set_collision_mask_value(2, false)
			#apply_force(Vector2(10, 2))
