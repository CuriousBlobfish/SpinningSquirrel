class_name BottleFragment extends RigidBody2D

var lifetime_timer : float = 10
var permanent_fragments : bool = false

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 30
	body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	if not permanent_fragments and self.visible:
		lifetime_timer -= delta
		if lifetime_timer < 0:
			self.queue_free()

func _on_body_entered(body: Node) -> void:
	if body is Squirrel:
		var squirrel : Squirrel = body as Squirrel
		squirrel.kill()
