extends Node

enum States {NOT_IN_PLAY, IN_PLAY, ACTIVE}
enum LoopStatus {ENTER_RIGHT, ENTER_LEFT, NOT_IN_LOOP}

var state : States = States.NOT_IN_PLAY
var loop_status : LoopStatus = LoopStatus.NOT_IN_LOOP

@export var timer : Timer
@export var time_display : RichTextLabel

@export var animal_hit_area : Area2D

@export var ball_handler : Node

@export var points_handler : Node

@export var telephone : Node2D

var flash_tween : Tween
var size_tween : Tween

var initial_hit_amt := 5
var hit_left := 5

var current_animal := ""
var capture_points := 5000

var is_paused := false

@export var saver_timer : Timer

@export var found_teller : RichTextLabel
@export var disappear_timer : Timer

@export var upper_block : StaticBody2D

func _ready() -> void:
	upper_block.get_child(0).set_deferred("disabled", true)
	
func push_out():
	state = States.IN_PLAY
	
func lost_ball():
	state = States.NOT_IN_PLAY
	
func pause() -> void:
	ball_handler.ball.get_child(0).set_deferred("freeze", true)
	
	if (!saver_timer.is_stopped() && !saver_timer.paused):
		saver_timer.paused = true
	
func unpause() -> void:
	ball_handler.ball.get_child(0).set_deferred("freeze", false)
	
	if (!saver_timer.is_stopped()):
		saver_timer.paused = false
		
func flash() -> void:
	if flash_tween and flash_tween.is_valid():
		flash_tween.kill()

	var sprite = animal_hit_area.find_child("Sprite2D")
	sprite.modulate = Color(2, 2, 2)

	flash_tween = create_tween().set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	flash_tween.tween_property(sprite, "modulate", Color(1, 1, 1), 0.3)
	
func puff_out() -> void:
	if size_tween and size_tween.is_valid():
		size_tween.kill()

	var sprite = animal_hit_area.find_child("Sprite2D")
	sprite.scale = Vector2(1.2, 1.2)

	flash_tween = create_tween().set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	flash_tween.tween_property(sprite, "scale", Vector2(1, 1), 0.3)
	
func ring():
	var unfound_animals = []
	
	for animal in Animals.animal_dict["animals"]:
		if (!animal.unlocked):
			unfound_animals.push_back(animal.name)
			
	if (unfound_animals.is_empty()):
		for animal in Animals.animal_dict["animals"]:
			unfound_animals.push_back(animal.name)
			
	current_animal = unfound_animals.pick_random()
		
	for animal in Animals.animal_dict["animals"]:
		if (animal.name == current_animal):
			animal_hit_area.walk_anim = animal.walk_anim
			animal_hit_area.idle_anim = animal.idle_anim
			
			animal_hit_area.find_child("Sprite2D").play(animal.idle_anim)
		
	animal_hit_area.find_child("StaticBody2D").find_child("CollisionShape2D").set_deferred("disabled", false)

	state = States.ACTIVE
	
	timer.start()
	time_display.visible = true
	
	animal_hit_area.visible = true
	hit_left = initial_hit_amt
	
	animal_hit_area.initialize()
	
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
	current_animal = ""
	animal_hit_area.find_child("StaticBody2D").find_child("CollisionShape2D").set_deferred("disabled", true)
	
	push_out()
	
	time_display.visible = false
	animal_hit_area.visible = false
	
	telephone.get_child(0).find_child("Sprite2D").play("normal")
	
func _on_timer_timeout() -> void:
	if (already_ringing()):
		found_teller.visible = true
		found_teller.text = "ANIMAL LOST :("
		disappear_timer.start()
				
		end_ringing()

func _on_left_loop_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && !is_in_loop() && ball_handler.not_in_top()):
		upper_block.get_child(0).set_deferred("disabled", false)
		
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
		upper_block.get_child(0).set_deferred("disabled", true)
		exit_loop()

func _on_left_loop_body_exited(body: Node2D) -> void:
	if (from_right_loop()):
		exit_loop()

func _on_animal_body_entered(body: Node2D) -> void:
	if (body.name == "Ball"):
		if (already_ringing()):
			flash()
			puff_out()
			
			hit_left -= 1
		
			if (hit_left == 0):
				for animal in Animals.animal_dict["animals"]:
					if (animal.name == current_animal):
						animal.unlocked = true
				points_handler.add_points(capture_points)
				end_ringing()
				
				found_teller.visible = true
				found_teller.text = "ANIMAL FOUND :>"
				disappear_timer.start()

func _on_stop_left_push_body_entered(body: Node2D) -> void:
	if (body.name == "Ball" && from_left_loop() && ball_handler.not_in_top()):
		body.linear_velocity = Vector2.ZERO
		body.apply_impulse(Vector2(-60, 2000))
		body.constant_force = Vector2(-60, 2000)

func _on_disappear_timeout() -> void:
	found_teller.visible = false
