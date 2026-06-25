class_name Bottle extends RigidBody2D

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 10
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	print("Collided with:", body.name)

	if body is Squirrel:
		var squirrel : Squirrel = body as Squirrel
		squirrel.kill()
