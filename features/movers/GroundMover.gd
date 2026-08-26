class_name GroundMover
extends Node

@export var walk_speed: float = 5.0
@export var acceleration: float = 12.0
@export var friction: float = 10.0

var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

var _input: InputReader

func set_input(input: InputReader) -> void:
	_input = input

func apply(body: CharacterBody3D, delta: float) -> void:
	_apply_gravity(body, delta)
	_apply_horizontal(body, delta)

func _apply_gravity(body: CharacterBody3D, delta: float) -> void:
	if not body.is_on_floor():
		body.velocity.y -= _gravity * delta
		
func _apply_horizontal(body: CharacterBody3D, delta: float) -> void:
	var dir2d := _input.move_direction
	var wish := (body.global_transform.basis * Vector3(dir2d.x, 0.0, dir2d.y)).normalized()

	if wish.length_squared() > 0.0:
		body.velocity.x = lerpf(body.velocity.x, wish.x * walk_speed, acceleration * delta)
		body.velocity.z = lerpf(body.velocity.z, wish.z * walk_speed, acceleration * delta)
	else:
		body.velocity.x = lerpf(body.velocity.x, 0.0, friction * delta)
		body.velocity.z = lerpf(body.velocity.z, 0.0, friction * delta)
