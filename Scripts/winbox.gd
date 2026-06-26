class_name WinBox extends Area2D

@export var closing_scene : PackedScene

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body is Squirrel:
		get_tree().change_scene_to_packed(closing_scene)
