extends Camera2D

@export var squirrel: CharacterBody2D

func _process(delta: float) -> void:
	self.global_position = squirrel.global_position
	if self.global_position.y < -1800.0:
		self.global_position.y = -1800
