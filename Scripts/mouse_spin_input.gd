class_name MouseSpinInput
extends Node

signal circle_detected(circle_score: float, average_speed: float)

const EMIT_COOLDOWN : float = 0.2
const MAX_POINTS : int = 200
const MIN_POINTS : int = 20
const REQUIRED_ROTATION : float = TAU * 0.9 # ~324 degrees

var points: Array[Vector2] = []
var speeds: Array[float] = []
var emit_cooldown_timer : float = EMIT_COOLDOWN

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var motion : InputEventMouseMotion = event as InputEventMouseMotion

		points.append(motion.position)
		speeds.append(motion.velocity.length())

		if points.size() > MAX_POINTS:
			points.pop_front()
			speeds.pop_front()

		_check_for_circle()

func _process(delta: float) -> void:
	emit_cooldown_timer -= delta
	if emit_cooldown_timer < 0:
		emit_cooldown_timer = 0

func _check_for_circle() -> void:
	if points.size() < MIN_POINTS:
		return

	var center : Vector2 = Vector2.ZERO

	for p : Vector2 in points:
		center += p

	center /= points.size()

	# Measure radius consistency
	var radii: Array[float] = []

	for p : Vector2 in points:
		radii.append(p.distance_to(center))

	var avg_radius : float = 0.0

	for r : float in radii:
		avg_radius += r

	avg_radius /= radii.size()

	if avg_radius < 10.0:
		return

	var radius_variance : float = 0.0

	for r: float in radii:
		var diff : float = r - avg_radius
		radius_variance += diff * diff

	radius_variance /= radii.size()

	var radius_std : float = sqrt(radius_variance)

	# 1.0 = perfect circle
	var circle_score : float = clamp(
		1.0 - (radius_std / avg_radius),
		0.0,
		1.0
	)

	# Measure angular sweep
	var total_rotation : float = 0.0

	for i: int in range(1, points.size()):
		var a1 : float = (points[i - 1] - center).angle()
		var a2 : float = (points[i] - center).angle()

		var delta : float = wrapf(a2 - a1, -PI, PI)

		total_rotation += delta

	if abs(total_rotation) >= REQUIRED_ROTATION:
		var avg_speed : float = 0.0

		for s : float in speeds:
			avg_speed += s

		avg_speed /= speeds.size()

		if emit_cooldown_timer <= 0:
			circle_detected.emit(circle_score, avg_speed)
		emit_cooldown_timer = EMIT_COOLDOWN

		points.clear()
		speeds.clear()
