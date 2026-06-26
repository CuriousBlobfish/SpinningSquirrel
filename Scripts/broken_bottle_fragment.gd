class_name BottleFragment extends RigidBody2D

var lifetime_timer : float = 10

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 10
	body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	lifetime_timer -= delta
	if lifetime_timer < 0:
		self.queue_free()

func _on_body_entered(body: Node) -> void:
	if body is Squirrel:
		var squirrel : Squirrel = body as Squirrel
		squirrel.kill()
