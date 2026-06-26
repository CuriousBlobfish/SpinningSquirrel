class_name BottleFragment extends RigidBody2D

var lifetime_timer : float = 10
var permanent_fragments : bool = false

func _process(delta: float) -> void:
	if not permanent_fragments and self.visible:
		lifetime_timer -= delta
		if lifetime_timer < 0:
			self.queue_free()
