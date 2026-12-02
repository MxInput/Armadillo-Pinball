extends Node

var lives := 3

@export var ball_spawn_pos : Vector2

@export var pusher : AnimatableBody2D

@export var ball : Node2D
@export var temp_ball : PackedScene

@export var camera : Camera2D

@export var side_blocker : StaticBody2D

@export var saver_timer : Timer
@export var saver_text : AnimatedSprite2D
var fade_in := false

@export var game_controller : Node

@export var block_lower : StaticBody2D

var max_dist := 300.0

var current_y
var max_y 

var amount := 0.0
var inc := 0.9
var released := true

var amt_to_reset := 0
var inc_amt := 5

var amt_to_quit := 0

var has_pushed := false
var has_pushed_diag := false
var has_pushed_diag2 := false

var left_already := false

var can_push := false

var exited_top := false

var initial_ball := true

var move_ball := false

@export var sparkles_container : Node

@export var ball_display : HBoxContainer

@export var right_loop_block : StaticBody2D

@export var ball_save_anim : TextureRect
@export var ball_loss_anim : TextureRect

var ball_active := true

@export var drop_ball : AudioStreamPlayer

@export var points_handler : Node

func _ready() -> void:
	drop_ball.play()
	
	current_y = pusher.global_position.y
	max_y = current_y + max_dist
	
	side_blocker.find_child("CollisionShape2D").set_deferred("disabled",true)
	block_lower.find_child("CollisionShape2D").set_deferred("disabled",true)

func _process(_delta: float) -> void:
	if (Input.is_action_pressed("ball")):
		released = false
		
	if (Input.is_action_just_released("ball")):
		released = true
		amount = 0.0
		
	if (!saver_timer.is_stopped() && saver_timer.time_left < 6):
		if (fade_in):
			saver_text.modulate.a -= 0.05
			
			if (saver_text.modulate.a <= .3):
				fade_in = false
		else:
			saver_text.modulate.a += 0.05
			
			if (saver_text.modulate.a >= 1):
				fade_in = true
				
	if (amt_to_reset >= 100):
		get_tree().reload_current_scene()
		
	if (amt_to_quit >= 100):
		get_tree().change_scene_to_file("res://nodes/title.tscn")
		
	if (Input.is_action_pressed("reset")):
		amt_to_reset += inc_amt
		
	if (Input.is_action_just_released("reset")):
		amt_to_reset = 0
		
	if (Input.is_action_pressed("quit")):
		amt_to_quit += inc_amt
		
	if (Input.is_action_just_released("quit")):
		amt_to_quit = 0
		
	if (lives > 0):
		if (ball_active && ball.get_child(0).global_position.y > 300):
			if (saver_timer.is_stopped()):
				ball_loss_anim.display_animation()
				lost_ball()
			else:
				ball_save_anim.display_animation()
				disappear_prev_blocks()
			
			ball.queue_free()
			
			ball_active = false
			
			if (lives <= 0):
				camera.game_on = false
				
				if (Animals.high_score == null || Animals.high_score < points_handler.total_points):
					Animals.high_score = points_handler.total_points
					
				Animals.last_score = points_handler.total_points
				get_tree().change_scene_to_file("res://nodes/title.tscn")
				
	if (move_ball):
		ball.global_position = ball_spawn_pos
		ball.get_child(0).linear_velocity = Vector2.ZERO
		ball.get_child(0).constant_force = Vector2.ZERO
		
		move_ball = false
		
func disappear_prev_blocks() -> void:
	camera.unfollow()
	enable_right_loop_block()
	
	side_blocker.find_child("CollisionShape2D").set_deferred("disabled",true)
	side_blocker.visible = false
	
	exited_top = false
	
	has_pushed = false
	
	for sparkle in sparkles_container.get_children():
		if (sparkle.find_child("AnimatedSprite2D").animation == "temp"):
			sparkle.find_child("AnimatedSprite2D").play_backwards("default")
			sparkle.backwards = true
	
func lost_ball() -> void:
	disappear_prev_blocks()
	initial_ball = true
	
	lives -= 1
	
	ball_display.get_child(lives).show_loss()

func activate_saver() -> void:
	saver_timer.start()
	saver_text.visible = true
	saver_text.modulate.a = 1
	
func end_saver() -> void:
	saver_text.visible = false
	
func _physics_process(delta: float) -> void:
	if (!released):
		pusher.global_position.y += amount
		amount += inc
		
		if (pusher.global_position.y >= max_y):
			pusher.global_position.y = max_y
			amount = 0.0
		
	if (released && pusher.global_position.y > current_y):
		pusher.global_position.y -= amount
		amount += inc
			
		if (pusher.global_position.y <= current_y):
			pusher.global_position.y = current_y
			amount = 0.0
			
	if (can_push && ball.get_child(0).linear_velocity.y >= 0):
		has_pushed = true
		ball.get_child(0).apply_impulse(Vector2(-20, 0))
		ball.get_child(0).add_constant_force(Vector2(-10, -2))
		exited_top = true
		
func _on_upper_area_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && !has_pushed):
		has_pushed = true
		
		body.add_constant_force(Vector2(-1000, -2000))

func _on_lower_area_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && !has_pushed && !left_already):
		can_push = true
		block_lower.find_child("CollisionShape2D").set_deferred("disabled",false)
		
func _on_lower_area_body_exited(body: Node2D) -> void:
	left_already = true
	can_push = false

func _on_pusher_body_entered(body: Node) -> void:
	if (body.name == "Ball"):
		if (body.find_child("Sprite2D").animation == "flail"):
			body.find_child("GPUParticles2D").position.y = 14.0
			body.find_child("Sprite2D").play("default")
			camera.follow()
			
		left_already = false
		has_pushed = false

func enable_side_block() -> void:
	side_blocker.find_child("CollisionShape2D").set_deferred("disabled",false)
	side_blocker.visible = true
	side_blocker.find_child("Sprite2D").play("default")	
	
func enable_right_loop_block() -> void:
	right_loop_block.find_child("CollisionPolygon2D").set_deferred("disabled",false)
	right_loop_block.visible = true
	right_loop_block.find_child("AnimatedSprite2D").play("default")	
	
func _on_top_detector_body_exited(body: Node2D) -> void:
	if (body.name == "Ball"):
		ball.get_child(0).physics_material_override.absorbent = false
		
		exited_top = true
		
		if (!side_blocker.visible):
			right_loop_block.find_child("CollisionPolygon2D").set_deferred("disabled",true)
			right_loop_block.visible = false
			
			enable_side_block()
			block_lower.find_child("CollisionShape2D").set_deferred("disabled",true)
		
		if (saver_timer.is_stopped() && initial_ball):
			initial_ball = false
			activate_saver()

func _on_ball_saver_timeout() -> void:
	end_saver()

func _on_top_push_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && (!not_in_top() || game_controller.from_right_loop())):
		body.constant_force = Vector2(0, 0)
		
func not_in_top() -> bool:
	return exited_top

func _on_top_push_body_exited(body: Node2D) -> void:
	if (body.name == "Ball" && (!not_in_top() || game_controller.from_right_loop())):
		if (body.linear_velocity.x > 0):
			body.apply_impulse(Vector2(-2000, 5000))


func _on_side_detector_body_exited(body: Node2D) -> void:
	if (body.name == "Ball"):
		ball.get_child(0).physics_material_override.absorbent = false
		ball.get_child(0).constant_force = Vector2(0.0, 0.0)
		exited_top = true
		
		right_loop_block.find_child("CollisionPolygon2D").set_deferred("disabled",true)
		right_loop_block.visible = false
			
		if (!side_blocker.visible):
			enable_side_block()
			block_lower.find_child("CollisionShape2D").set_deferred("disabled",true)
		
		if (saver_timer.is_stopped() && initial_ball):
			initial_ball = false
			activate_saver()

func _on_ball_holder_body_entered(body: Node) -> void:
	if (body.name == "Ball"):
		if (body.find_child("Sprite2D").animation == "flail"):
			camera.follow()
			body.find_child("GPUParticles2D").position.y = 14.0
			body.find_child("Sprite2D").play("default")

func _on_ball_save_animation_finished() -> void:
	if (lives > 0):
		ball_active = true
		
		drop_ball.play()
	
		ball = temp_ball.instantiate()
		ball.get_child(0).physics_material_override.absorbent = true
		get_parent().add_child(ball)
		move_ball = true
				
		camera.ball = ball

func _on_ball_loss_animation_finished() -> void:
	if (lives > 0):
		ball_active = true
		
		drop_ball.play()
		
		ball = temp_ball.instantiate()
		ball.get_child(0).physics_material_override.absorbent = true
		get_parent().add_child(ball)
		move_ball = true
				
		camera.ball = ball
