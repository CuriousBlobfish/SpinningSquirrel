extends Camera2D

@onready var squirrel: CharacterBody2D = $"../Squirrel"

func _process(delta: float) -> void:
	self.global_position = squirrel.global_position
