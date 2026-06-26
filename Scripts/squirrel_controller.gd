class_name Squirrel extends CharacterBody2D

const SPEED: float = 300.0
const JUMP_VELOCITY : float = -80.0
const ROTATION_BOOST : float = 6
const ROTATION_FRICTION : float = 0.06

var rotation_speed : float = 0

var spawn_location : Vector2

@export var ceiling : Node2D

@onready var body_animated_sprite_2d: AnimatedSprite2D = $Sprites/BodyAnimatedSprite2D
@onready var tail_animated_sprite_2d: AnimatedSprite2D = $Sprites/TailAnimatedSprite2D
@onready var mouse_spin_input: MouseSpinInput = $"MouseSpinInput"
@onready var zap_effect: AnimatedSprite2D = $Sprites/ElectrocutionEffect/ZapEffect
@onready var skeleton_sprite: Sprite2D = $Sprites/ElectrocutionEffect/SkeletonSprite
@onready var electrocution_effect: Node2D = $Sprites/ElectrocutionEffect

func _ready() -> void:
	mouse_spin_input.circle_detected.connect(on_circle_drawn)
	spawn_location = self.global_position
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	electrocution_effect.visible = false

func _input(event: InputEvent) -> void:
	if Input.mouse_mode == Input.MOUSE_MODE_CONFINED_HIDDEN:
		if event.is_action_pressed("ui_cancel"):
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton:
		var inputMouseButtonEvent : InputEventMouseButton = event as InputEventMouseButton
		if inputMouseButtonEvent.button_index == MOUSE_BUTTON_LEFT and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN

func on_circle_drawn(circle_score: float, average_speed: float) -> void:
	var below_cieling : bool = self.global_position.y > ceiling.global_position.y
	if below_cieling:
		velocity.y += JUMP_VELOCITY
	else:
		var distance_above_cieling : float = abs(self.global_position.y - ceiling.global_position.y)
		var jump_vel : float = JUMP_VELOCITY - distance_above_cieling
		jump_vel = jump_vel if jump_vel >= 0 else 0
		velocity.y += jump_vel
	rotation_speed += ROTATION_BOOST

func _process(delta: float) -> void:
	if is_on_floor():
		body_animated_sprite_2d.play("sitting")
		tail_animated_sprite_2d.visible = false
	else:
		body_animated_sprite_2d.play("flying")
		tail_animated_sprite_2d.visible = true
	tail_animated_sprite_2d.speed_scale = rotation_speed

func _physics_process(delta: float) -> void:
	rotation_speed -= ROTATION_FRICTION
	if rotation_speed < 0:
		rotation_speed = 0
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if is_on_ceiling() or is_on_floor():
		rotation_speed = 1

	# Get the input direction and handle the movement/deceleration.
	var direction : float = Input.get_axis("left", "right")
	if direction and not is_on_floor():
		velocity.x = direction * SPEED
		if direction < 0:
			body_animated_sprite_2d.flip_h = true
			tail_animated_sprite_2d.flip_h = true
			zap_effect.flip_h = true
			skeleton_sprite.flip_h = true
		else:
			body_animated_sprite_2d.flip_h = false
			tail_animated_sprite_2d.flip_h = false
			zap_effect.flip_h = false
			skeleton_sprite.flip_h = false
	else:
		velocity.x = 0
	move_and_slide()

func electrocute() -> void:
	body_animated_sprite_2d.visible = false
	tail_animated_sprite_2d.visible = false
	electrocution_effect.visible = true
	self.process_mode = Node.PROCESS_MODE_DISABLED
	await get_tree().create_timer(2).timeout
	kill()

func kill() -> void:
	get_tree().reload_current_scene()
	
