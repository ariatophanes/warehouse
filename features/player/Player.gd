class_name Player
extends CharacterBody3D

@onready var _input:  InputReader = $InputReader
@onready var _mover:  GroundMover = $GroundMover
@onready var _look:   FpsLook     = $FpsLook
@onready var _camera: Camera3D    = $CameraMount/Camera3D

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_mover.set_input(_input)
	_look.set_input(_input)


func _physics_process(delta: float) -> void:
	_mover.apply(self, delta)
	_look.apply(self, _camera)
	move_and_slide()
