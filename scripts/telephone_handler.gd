extends Area2D

var game_controller : Node

@export var sprite : AnimatedSprite2D

@export var animal_active : TextureRect

@export var ring_sfx : AudioStreamPlayer

func _ready() -> void:
	game_controller = get_parent().get_parent().find_child("GameController")

func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Ball"):
		if (!game_controller.already_ringing()):
			ring_sfx.play()
			game_controller.pause()
			animal_active.display_animation()
			sprite.play("ringing")
