extends Camera2D

@export var squirrel: CharacterBody2D

func _process(delta: float) -> void:
	self.global_position = squirrel.global_position
