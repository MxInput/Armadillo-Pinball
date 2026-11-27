extends Area2D

@export var sprite : AnimatedSprite2D

var ball_handler : Node

var backwards := false

func _ready() -> void:
	ball_handler = get_parent().get_parent().find_child("BallHandler")
	
func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Ball"):
		if (body.find_child("Sprite2D").animation != "flail"):
			if (!sprite.is_playing()):
				sprite.play("default")
				backwards = false

func _on_animated_sprite_2d_animation_finished() -> void:
	if (sprite.animation == "default" && !backwards):
		sprite.play("temp")
