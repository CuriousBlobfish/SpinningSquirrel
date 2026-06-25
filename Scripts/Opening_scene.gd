extends Node2D

@export var world_scene : PackedScene

@onready var scenes: Array[Node2D] = [$Scene1,  $Scene2,  $Scene3]

const time_per_scene : float = 2
var scene : int
var timer : float

func _ready() -> void:
	scenes[1].visible = false
	scenes[2].visible = false
	scene = 0

func _process(delta: float) -> void:
	if (timer > (scene + 1) * time_per_scene and scenes[scene].visible):
		scene += 1
		if scene > len(scenes) - 1:
			get_tree().change_scene_to_packed(world_scene)
		else:
			scenes[scene - 1].visible = false
			scenes[scene].visible = true
	timer += delta
