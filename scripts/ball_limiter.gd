extends RigidBody2D
	
var ball_handler : Node

func _ready() -> void:
	ball_handler = get_tree().root.get_child(0).find_child("BallHandler")
		
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if (state.linear_velocity.length() > 3000):
		state.linear_velocity = (state.linear_velocity.normalized()) * 3000
