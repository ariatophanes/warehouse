class_name FpsLook
extends Node

@export var sensitivity: float = 0.002
@export var pitch_min: float   = -89.0
@export var pitch_max: float   =  89.0

var _pitch_deg: float = 0.0
var _input: InputReader

func set_input(input: InputReader) -> void:
	_input = input


func apply(body: Node3D, camera: Camera3D) -> void:
	## Вызывается из Player._physics_process.
	var delta := _input.consume_look_delta()
	if delta == Vector2.ZERO:
		return
	body.rotate_y(-delta.x * sensitivity)
	_pitch_deg -= delta.y * rad_to_deg(sensitivity)
	_pitch_deg = clampf(_pitch_deg, pitch_min, pitch_max)
	camera.rotation_degrees.x = _pitch_deg
