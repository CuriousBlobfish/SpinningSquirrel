extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export_enum("flying", "sitting") var animation: String

func _ready() -> void:
	animated_sprite_2d.play(animation)
