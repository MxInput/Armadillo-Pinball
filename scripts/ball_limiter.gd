extends RigidBody2D
	
var ball_handler : Node

@export var thump : AudioStreamPlayer

var prev_v 

func _ready() -> void:
	ball_handler = get_tree().root.get_child(0).find_child("BallHandler")
	
func _physics_process(delta: float) -> void:
	prev_v = linear_velocity.length()
	
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if (state.linear_velocity.length() > 3000):
		state.linear_velocity = (state.linear_velocity.normalized()) * 3000

	
func _on_body_entered(body: Node) -> void:
	var current_v = linear_velocity.length()
	var diff = current_v - prev_v
	
	var audio_volume
	
	if (diff > 0):
		audio_volume = remap(diff, 0.0, 500.0, -25.0, -10.0)	
	elif (diff <= 0):
		audio_volume = remap(diff, -500.0, 0.0, -10.0, -25.0)	
	
	thump.volume_db = clamp(audio_volume, -25.0, -10.0)
	thump.play()
