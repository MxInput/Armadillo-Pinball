extends Camera2D

@export var ball : Node2D
var game_on := true

func _process(_delta: float) -> void:
	if (game_on):
		global_position.y = ball.get_child(0).global_position.y
		
