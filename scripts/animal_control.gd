extends Area2D

@export var game_controller : Node

@export var lower_bound : Vector2
@export var upper_bound : Vector2
@export var middle_bound : Vector2

@export var sprite : AnimatedSprite2D

@export var collider_block : CollisionShape2D

var max_chance := 20

@export var timer : Timer
var max_wait := 10.0
var min_wait := 6.0

var walk_anim := "zebra_walk"
var idle_anim := "zebra_idle"

enum Positions {LEFT, MIDDLE, RIGHT}
var current_spot := Positions.MIDDLE

func _ready() -> void:
	collider_block.set_deferred("disabled", true)
	
func _process(delta: float) -> void:
	if (current_spot == Positions.MIDDLE):
		return_center()
	elif (current_spot == Positions.RIGHT):
		move_right()
	else:
		move_left()
		
func initialize() -> void:
	current_spot = Positions.MIDDLE
	global_position = middle_bound
	
	timer.wait_time = randf_range(min_wait, max_wait)
	timer.start()
	
func move_right() -> void:
	if (global_position.x < upper_bound.x):
		sprite.flip_h = true
		
		if (sprite.animation != walk_anim):
			sprite.play(walk_anim)
		
		global_position.x += 1
		
		if (global_position.x >= upper_bound.x):
			sprite.play(idle_anim)
			global_position.x = upper_bound.x
	
func move_left() -> void:
	if (global_position.x > lower_bound.x):
		sprite.flip_h = false
		
		if (sprite.animation != walk_anim):
			sprite.play(walk_anim)
		
		global_position.x -= 1
		
		if (global_position.x <= lower_bound.x):
			sprite.play(idle_anim)
			global_position.x = lower_bound.x

func return_center() -> void:
	if (global_position.x > middle_bound.x):
		sprite.flip_h = false
		
		if (sprite.animation != walk_anim):
			sprite.play(walk_anim)
		
		global_position.x -= 1
		
		if (global_position.x <= middle_bound.x):
			sprite.play(idle_anim)
			global_position.x = middle_bound.x
	elif (global_position.x < middle_bound.x):
		sprite.flip_h = true
		
		if (sprite.animation != walk_anim):
			sprite.play(walk_anim)
		
		global_position.x += 1
		
		if (global_position.x >= middle_bound.x):
			sprite.play(idle_anim)
			global_position.x = middle_bound.x
	
func randomize_action() -> void:
	if (current_spot == Positions.LEFT || current_spot == Positions.RIGHT):
		var chance := randi_range(1, max_chance)
		
		if (chance > 7):
			current_spot = Positions.MIDDLE
	else:
		var chance := randi_range(1, max_chance)
		
		if (chance < 6):
			current_spot = Positions.RIGHT
		elif (chance < 12):
			current_spot = Positions.LEFT
	
func _on_timer_timeout() -> void:
	if (game_controller.already_ringing()):
		timer.wait_time = randf_range(min_wait, max_wait)
		timer.start()
		
		randomize_action()
