extends Node

var spinner_meter := 0
var max := 100
var inc := 100

var kickback_active := false

@export var right_kb : RigidBody2D
@export var right_kb_sprite : AnimatedSprite2D

@export var left_kb : RigidBody2D
@export var left_kb_sprite : AnimatedSprite2D

@export var spinner_sprite : AnimatedSprite2D

@export var spin_sfx : AudioStreamPlayer

func disable_kickback():
	spinner_meter = 0
	
	right_kb.visible = false
	right_kb.find_child("CollisionShape2D").set_deferred("disabled",true)

	left_kb.visible = false
	left_kb.find_child("CollisionShape2D").set_deferred("disabled",true)
	
	spinner_sprite.play("dog_idle")
	
func activate_kickback():
	kickback_active = true
	
	swap_to_right()
	
func is_kickback_active():
	return kickback_active
	
func swap_to_right():
	left_kb.visible = false
	left_kb.find_child("CollisionShape2D").set_deferred("disabled",true)
	
	right_kb.visible = true
	right_kb.find_child("CollisionShape2D").set_deferred("disabled",false)
	right_kb_sprite.play("appear")
	
func swap_to_left():
	right_kb.visible = false
	right_kb.find_child("CollisionShape2D").set_deferred("disabled",true)
	
	left_kb.visible = true
	left_kb.find_child("CollisionShape2D").set_deferred("disabled",false)
	left_kb_sprite.play("appear")
	
func _ready() -> void:
	disable_kickback()
	
func _on_spinner_body_entered(body: Node2D) -> void:
	if (body.name == "Ball"):
		spin_sfx.play()
		
		if (body.linear_velocity.x >= 0):
			if (!is_kickback_active()):
				spinner_sprite.play("spin")
			else:
				spinner_sprite.play("check_spin")
							
		if (body.linear_velocity.x < 0):
			if (!is_kickback_active()):
				spinner_sprite.play_backwards("spin")
			else:
				spinner_sprite.play_backwards("check_spin")
				
		if (spinner_meter < max):
			spinner_meter += inc
			
			if (spinner_meter > max):
				spinner_meter = max
			
			if (spinner_meter == max && !kickback_active):
				activate_kickback()

func _on_r_kickback_body_entered(body: Node) -> void:	
	if (body.name == "Ball"):
		kickback_active = false
	
		disable_kickback()
	
		body.apply_impulse(Vector2(0, -500))

func _on_l_kickback_body_entered(body: Node) -> void:
	if (body.name == "Ball"):
		kickback_active = false
	
		disable_kickback()
	
		body.apply_impulse(Vector2(0, -500))

func _on_r_sprite_animation_finished() -> void:
	if (right_kb_sprite.animation == "appear"):
		right_kb_sprite.play("idle")

func _on_l_sprite_animation_finished() -> void:
	if (left_kb_sprite.animation == "appear"):
		left_kb_sprite.play("idle")

func _on_sprite_2d_animation_finished() -> void:
	spinner_sprite.play("check_idle")
