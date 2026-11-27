extends Camera2D

@export var ball : Node2D
var game_on := false

func _process(delta: float) -> void:
	if (game_on):
		global_position.y = ball.get_child(0).global_position.y
		
func unfollow() -> void:
	game_on = false
	global_position.y = limit_bottom
	
func follow() -> void:
	game_on = true
