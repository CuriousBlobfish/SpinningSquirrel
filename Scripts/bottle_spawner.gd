extends Node2D

@export var bottle : PackedScene

var timer : float
const spawn_time : float = 1

func _process(delta: float) -> void:
	if timer > spawn_time:
		var bottle : Bottle = bottle.instantiate()
		get_tree().root.add_child(bottle)
		bottle.global_position = global_position
		bottle.rotate(randf()*2*PI)
		timer = 0
	timer += delta
