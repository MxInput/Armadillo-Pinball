extends Node

var lives := 3

@export var ball_spawn_pos : Vector2

@export var pusher : RigidBody2D

@export var ball_teller : RichTextLabel

@export var ball : Node2D
@export var temp_ball : PackedScene

@export var camera : Camera2D

@export var side_blocker : StaticBody2D

@export var top_blocker : StaticBody2D
@export var top_detector : Area2D

@export var saver_timer : Timer
@export var saver_text : RichTextLabel

var max_dist := 300.0

var current_y
var max_y 

var amount := 0.0
var inc := 1.0
var released := true

var amt_to_reset := 0
var inc_amt := 2

var has_pushed := false

var left_already := false

var can_push := false

func _ready() -> void:
	current_y = pusher.global_position.y
	max_y = current_y + max_dist
	
	ball_teller.text = "Balls Left: " + str(lives)
	
	top_blocker.find_child("CollisionShape2D").set_deferred("disabled",true)
	side_blocker.find_child("CollisionShape2D").set_deferred("disabled",true)

func _process(_delta: float) -> void:
	if (amt_to_reset >= 100):
		get_tree().reload_current_scene()
		
	if (Input.is_action_pressed("reset")):
		amt_to_reset += inc_amt
		
	if (Input.is_action_just_released("reset")):
		amt_to_reset = 0
		
	if (lives > 0):
		if (ball.get_child(0).global_position.y > 300):
			if (saver_timer.is_stopped()):
				lost_ball()
			else:
				disappear_prev_blocks()
			
			ball.queue_free()
			
			if (lives > 0):
				ball = temp_ball.instantiate()
				get_parent().add_child(ball)
				ball.global_position = ball_spawn_pos
				
				ball.get_child(0).linear_velocity = Vector2.ZERO
				
				camera.ball = ball
			else:
				camera.game_on = false
		
func disappear_prev_blocks() -> void:
	side_blocker.visible = false
	
	top_blocker.visible = false
	top_blocker.find_child("CollisionShape2D").set_deferred("disabled",true)
	
	has_pushed = false
	
func lost_ball() -> void:
	disappear_prev_blocks()
	
	lives -= 1
	
	if (lives == 0):
		ball_teller.text = "GAME OVER"
	else:
		ball_teller.text = "Balls Left: " + str(lives)
	
func activate_saver() -> void:
	saver_timer.start()
	saver_text.visible = true
	
func end_saver() -> void:
	saver_text.visible = false
	
func _physics_process(_delta: float) -> void:
	if (Input.is_action_pressed("ball")):
		released = false
		
		pusher.global_position.y += amount
		amount += inc
		
		if (pusher.global_position.y >= max_y):
			pusher.global_position.y = max_y
			amount = 0.0
		
	if (Input.is_action_just_released("ball")):
		released = true
		
	if (released && pusher.global_position.y > current_y):
		pusher.global_position.y -= amount
		amount += inc
		
		if (pusher.global_position.y <= current_y):
			pusher.global_position.y = current_y
			amount = 0.0
			
	if (can_push && ball.get_child(0).linear_velocity.y >= 0):
		has_pushed = true
		ball.get_child(0).apply_impulse(Vector2(-50, 0))
		
		if (saver_timer.is_stopped()):
			activate_saver()
			
		top_blocker.visible = true
		top_blocker.find_child("CollisionShape2D").set_deferred("disabled",false)

func _on_upper_area_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && !has_pushed):
		has_pushed = true
		
		body.apply_impulse(Vector2(0, -500))
		side_blocker.visible = true	
		
		if (saver_timer.is_stopped()):
			activate_saver()

func _on_lower_area_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && !has_pushed && !left_already):
		can_push = true

func _on_lower_area_body_exited(body: Node2D) -> void:
	left_already = true
	can_push = false

func _on_pusher_body_entered(body: Node) -> void:
	if (body.name == "Ball"):
		left_already = false
		has_pushed = false

func _on_top_detector_body_exited(body: Node2D) -> void:
	if (body.name == "Ball"):
		top_blocker.visible = true
		top_blocker.find_child("CollisionShape2D").set_deferred("disabled",false)

func _on_ball_saver_timeout() -> void:
	end_saver()

func _on_side_detector_body_exited(body: Node2D) -> void:
	if (body.name == "Ball"):
		top_blocker.visible = true
		top_blocker.find_child("CollisionShape2D").set_deferred("disabled",false)

func _on_lower_below_area_body_entered(body: Node2D) -> void:
	pass # Replace with function body.

func _on_lower_below_area_body_exited(body: Node2D) -> void:
	pass # Replace with function body.
