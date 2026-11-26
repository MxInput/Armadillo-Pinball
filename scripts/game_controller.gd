extends Node

enum States {NOT_IN_PLAY, IN_PLAY, ACTIVE}
enum LoopStatus {ENTER_RIGHT, ENTER_LEFT, NOT_IN_LOOP}

var state : States = States.NOT_IN_PLAY
var loop_status : LoopStatus = LoopStatus.NOT_IN_LOOP

@export var timer : Timer
@export var time_display : RichTextLabel

@export var animal_hit_area : Area2D

@export var ball_handler : Node

var initial_hit_amt := 5
var hit_left := 5

func push_out():
	state = States.IN_PLAY
	
func lost_ball():
	state = States.NOT_IN_PLAY
	
func ring():
	state = States.ACTIVE
	
	timer.start()
	time_display.visible = true
	
	animal_hit_area.visible = true
	hit_left = initial_hit_amt
	
func is_in_loop():
	return (loop_status == LoopStatus.ENTER_RIGHT || loop_status == LoopStatus.ENTER_LEFT)

func from_right_loop():
	return (loop_status == LoopStatus.ENTER_RIGHT)
	
func from_left_loop():
	return (loop_status == LoopStatus.ENTER_LEFT)
	
func enter_left_loop():
	loop_status = LoopStatus.ENTER_LEFT
	
func enter_right_loop():
	loop_status = LoopStatus.ENTER_RIGHT
	
func exit_loop():
	loop_status = LoopStatus.NOT_IN_LOOP
		
func already_ringing():
	return (state == States.ACTIVE)
	
func _process(delta: float) -> void:
	if (already_ringing()):
		var min = int(timer.time_left / 60)
		var sec = int((timer.time_left - (min * 60)) )
		
		if (sec < 10):
			time_display.text = str(min) + ":0" + str(sec)
		else:
			time_display.text = str(min) + ":" + str(sec)
			
func end_ringing() -> void:
	push_out()
	
	time_display.visible = false
	animal_hit_area.visible = false
	
func _on_timer_timeout() -> void:
	end_ringing()

func _on_left_loop_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && !is_in_loop() && ball_handler.not_in_top()):
		body.linear_velocity = Vector2.ZERO
		body.apply_impulse(Vector2(0, -500))
		body.add_constant_force(Vector2(1000, -3000))
		enter_left_loop()

func _on_right_loop_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && !is_in_loop() && ball_handler.not_in_top()):
		body.linear_velocity = Vector2.ZERO
		body.add_constant_force(Vector2(-1000, -2000))
		enter_right_loop()
		
	if (body.name == "Ball" && from_left_loop()):
		body.constant_force = Vector2.ZERO

func _on_right_loop_body_exited(body: Node2D) -> void:
	if (from_left_loop()):
		exit_loop()

func _on_left_loop_body_exited(body: Node2D) -> void:
	if (from_right_loop()):
		exit_loop()

func _on_animal_body_entered(body: Node2D) -> void:
	if (body.name == "Ball"):
		hit_left -= 1
	
		if (hit_left == 0):
			end_ringing()

func _on_stop_left_push_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && from_left_loop() && ball_handler.not_in_top()):
		body.linear_velocity = Vector2.ZERO
		body.apply_impulse(Vector2(-60, 2000))
		body.constant_force = Vector2(-60, 2000)
