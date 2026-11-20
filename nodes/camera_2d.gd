extends Camera2D

@export var ball : RigidBody2D

func _process(delta: float) -> void:
	global_position.y = ball.global_position.y
