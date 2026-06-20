extends CharacterBody2D

const SPEED: float = 300.0
const JUMP_VELOCITY : float = -400.0

@onready var body_animated_sprite_2d: AnimatedSprite2D = $BodyAnimatedSprite2D
@onready var tail_animated_sprite_2d: AnimatedSprite2D = $TailAnimatedSprite2D

func _process(delta: float) -> void:
	if is_on_floor():
		body_animated_sprite_2d.play("sitting")
		tail_animated_sprite_2d.visible = false
	else:
		body_animated_sprite_2d.play("flying")
		tail_animated_sprite_2d.visible = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction : float = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		if direction < 0:
			body_animated_sprite_2d.flip_h = true
			tail_animated_sprite_2d.flip_h = true
		else:
			body_animated_sprite_2d.flip_h = false
			tail_animated_sprite_2d.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
