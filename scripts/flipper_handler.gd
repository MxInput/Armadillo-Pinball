extends Node

@export var l_flipper : Node2D
@export var l_flipper_body : Flipper
@export var l_flipper_sprite : Sprite2D

@export var r_flipper : Node2D
@export var r_flipper_body : Flipper

@export var upper_r_flipper : Node2D
@export var upper_r_flipper_body : Flipper

var gravity := 10.0

@export var spinner_handler : Node

func _physics_process(_delta: float) -> void:
	if (Input.is_action_pressed("l_flip")):
		l_flipper_body.hold()
		if (l_flipper_body.rotation_degrees > -52):
			if (l_flipper_body.get_amount() < 0.6):
				l_flipper_body.set_amount(0.6)
			
			l_flipper_body.rotation_degrees -= l_flipper_body.get_amount()
			l_flipper_body.add_inc()
		
		if (spinner_handler.is_kickback_active()):
			spinner_handler.swap_to_right()
			
	if (Input.is_action_just_released("l_flip")):
		l_flipper_body.clear_amount()
		l_flipper_body.release()
		
	if (Input.is_action_pressed("r_flip")):
		r_flipper_body.hold()
		if (r_flipper_body.rotation_degrees < 52):
			if (r_flipper_body.get_amount() < 0.6):
				r_flipper_body.set_amount(0.6)
			
			r_flipper_body.rotation_degrees += r_flipper_body.get_amount()
			r_flipper_body.add_inc()
			
		upper_r_flipper_body.hold()
		if (upper_r_flipper_body.rotation_degrees < 52):
			if (upper_r_flipper_body.get_amount() < 0.6):
				upper_r_flipper_body.set_amount(0.6)
			
			upper_r_flipper_body.rotation_degrees += upper_r_flipper_body.get_amount()
			upper_r_flipper_body.add_inc()
			
		if (spinner_handler.is_kickback_active()):
			spinner_handler.swap_to_left()
			
	if (Input.is_action_just_released("r_flip")):
		r_flipper_body.clear_amount()
		r_flipper_body.release()
		
		upper_r_flipper_body.clear_amount()
		upper_r_flipper_body.release()
		
	if l_flipper_body.is_released():
		if (l_flipper_body.rotation_degrees < 15.0):
			l_flipper_body.rotation_degrees += l_flipper_body.get_amount()
			l_flipper_body.add_inc()
				
		if (l_flipper_body.rotation_degrees > 15.0):
			l_flipper_body.rotation_degrees = 15.0
			
			l_flipper_body.clear_amount()
			
	if r_flipper_body.is_released():
		if (r_flipper_body.rotation_degrees > -15.0):
			r_flipper_body.rotation_degrees -= r_flipper_body.get_amount()
			r_flipper_body.add_inc()
				
		if (r_flipper_body.rotation_degrees < -15.0):
			r_flipper_body.rotation_degrees = -15.0
			
			r_flipper_body.clear_amount()
			
		if (upper_r_flipper_body.rotation_degrees > -15.0):
			upper_r_flipper_body.rotation_degrees -= upper_r_flipper_body.get_amount()
			upper_r_flipper_body.add_inc()
				
		if (upper_r_flipper_body.rotation_degrees < -15.0):
			upper_r_flipper_body.rotation_degrees = -15.0
			
			upper_r_flipper_body.clear_amount()
					
			
