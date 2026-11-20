extends Node

var lives := 3

@export var pusher : RigidBody2D

var max_dist := 100.0

var current_y
var max_y 

var amount := 0.0
var inc := 2.0
var released := true

func _ready() -> void:
	current_y = pusher.global_position.y
	max_y = current_y + max_dist
	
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
		
