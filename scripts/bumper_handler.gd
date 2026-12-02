extends Node2D

@export var points : int

var point_handler : Node

@export var knock_back_factor := Vector2(40.0, 700.0)

@export var points_template : PackedScene

@export var enter_timer : Timer

var ball 
var push_back := false
var can_enter := true

var flash_tween: Tween
var size_tween: Tween

@export var bumper_sfx : AudioStreamPlayer

func _ready() -> void:
	point_handler = get_parent().find_child("PointHandler")
	
func flash() -> void:
	if flash_tween and flash_tween.is_valid():
		flash_tween.kill()

	var sprite = get_child(0).find_child("Sprite2D")
	sprite.modulate = Color(2, 2, 2)

	flash_tween = create_tween().set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	flash_tween.tween_property(sprite, "modulate", Color(1, 1, 1), 0.3)
	
func puff_out() -> void:
	if size_tween and size_tween.is_valid():
		size_tween.kill()

	var sprite = get_child(0).find_child("Sprite2D")
	sprite.scale = Vector2(1.2, 1.2)

	flash_tween = create_tween().set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	flash_tween.tween_property(sprite, "scale", Vector2(1, 1), 0.3)
	
func _on_bumper_body_body_entered(body: Node) -> void:
	if (body.name == "Ball" && can_enter):
		bumper_sfx.play()
		
		var points_display = points_template.instantiate()
		add_child(points_display)
		points_display.global_position = global_position
		
		points_display.text = str(points)
		
		point_handler.add_points(points)
		
		ball = body
		push_back = true
		can_enter = false
		enter_timer.start()
		
		flash()
		puff_out()
		
func _physics_process(delta: float) -> void:
	if (push_back):
		ball.apply_impulse(knock_back_factor * ball.linear_velocity.normalized() * -1)
		push_back = false
		
func _on_timer_timeout() -> void:
	can_enter = true
