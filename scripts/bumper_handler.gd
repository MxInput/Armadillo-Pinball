extends Node2D

@export var points : int

var point_handler : Node

@export var knock_back_factor := Vector2(40.0, 1400.0)

@export var points_template : PackedScene

@export var enter_timer : Timer

var ball 
var push_back := false
var can_enter := true

func _ready() -> void:
	point_handler = get_parent().find_child("PointHandler")
	
func _on_bumper_body_body_entered(body: Node) -> void:
	if (body.name == "Ball" && can_enter):
		var points_display = points_template.instantiate()
		get_parent().add_child(points_display)
		points_display.global_position = global_position
		
		points_display.text = str(points)
		
		point_handler.add_points(points)
		
		ball = body
		push_back = true
		can_enter = false
		enter_timer.start()
		
func _physics_process(delta: float) -> void:
	if (push_back):
		ball.apply_impulse(knock_back_factor * ball.linear_velocity.normalized() * -1)
		push_back = false
		
func _on_timer_timeout() -> void:
	can_enter = true
