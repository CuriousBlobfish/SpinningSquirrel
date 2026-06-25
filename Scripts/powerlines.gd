class_name Powerlines extends Area2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	print("Collided with:", body.name)

	if body is Squirrel:
		var squirrel : Squirrel = body as Squirrel
		squirrel.kill()
