extends Node

@export var l_flipper : Node2D
@export var l_flipper_body : Area2D
@export var l_flipper_sprite : Sprite2D
@export var l_flipper_edge : Node2D

@export var r_flipper : Node2D

var gravity := 10.0

var amt = 0.0
var inc = 0.2

var l_released := true

func _physics_process(delta: float) -> void:
	if l_released:
		if (l_flipper_body.rotation_degrees < 30.0):
			l_flipper_body.rotation_degrees += amt
			amt += inc
				
		if (l_flipper_body.rotation_degrees > 30.0):
			l_flipper_body.rotation_degrees = 30.0
			
			amt = 0.0
				
func _input(event: InputEvent) -> void:
	if (event.is_action("l_flip")):
		l_released = false
		if (l_flipper_body.rotation_degrees > -52):
			if (amt < 0.6):
				amt = 0.6
			
			l_flipper_body.rotation_degrees -= amt
			amt += inc
			
	if (event.is_action_released("l_flip")):
		amt = 0.0
		l_released = true
			
