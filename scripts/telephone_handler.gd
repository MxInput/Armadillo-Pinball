extends Area2D

var game_controller : Node

@export var sprite : AnimatedSprite2D

func _ready() -> void:
	game_controller = get_parent().get_parent().find_child("GameController")

func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Ball"):
		if (!game_controller.already_ringing()):
			game_controller.ring()
			sprite.play("ringing")
