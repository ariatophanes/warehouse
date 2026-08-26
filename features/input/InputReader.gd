class_name InputReader
extends Node

var move_direction: Vector2 = Vector2.ZERO
var look_delta: Vector2     = Vector2.ZERO

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		look_delta += event.relative

func _process(_delta: float) -> void:
	move_direction = Vector2(
			Input.get_axis("move_left",    "move_right"),
			Input.get_axis("move_forward", "move_back")
	).normalized()

	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func consume_look_delta() -> Vector2:
	var delta := look_delta
	look_delta = Vector2.ZERO
	return delta
