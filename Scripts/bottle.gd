class_name Bottle extends RigidBody2D

@onready var broken_bottle_bottom: BottleFragment = $BrokenBottleBottom
@onready var broken_bottle_top: BottleFragment = $BrokenBottleTop

@export var permanent_fragments : bool

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 10
	body_entered.connect(_on_body_entered)
	broken_bottle_bottom.process_mode = Node.PROCESS_MODE_DISABLED
	broken_bottle_top.process_mode = Node.PROCESS_MODE_DISABLED
	broken_bottle_bottom.visible = false
	broken_bottle_top.visible = false
	broken_bottle_bottom.permanent_fragments = permanent_fragments
	broken_bottle_top.permanent_fragments = permanent_fragments

func _on_body_entered(body: Node) -> void:
	var root: Node = get_tree().get_root()
	broken_bottle_bottom.reparent(root)
	broken_bottle_top.reparent(root)
	broken_bottle_bottom.process_mode = Node.PROCESS_MODE_INHERIT
	broken_bottle_top.process_mode = Node.PROCESS_MODE_INHERIT
	broken_bottle_bottom.visible = true
	broken_bottle_top.visible = true
	if body is Squirrel:
		var squirrel : Squirrel = body as Squirrel
		squirrel.kill()
	await get_tree().process_frame
	self.queue_free()
