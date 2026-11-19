extends Node

@export var l_flipper : Node2D
@export var l_flipper_body : RigidBody2D
@export var l_flipper_sprite : Sprite2D
@export var l_flipper_edge : Node2D

@export var r_flipper : Node2D

func _input(event: InputEvent) -> void:
	if (event.is_action("l_flip")):
		l_flipper_body.apply_torque(-120000)
