class_name Flipper extends RigidBody2D

var amount := 0.0
var inc := 1.0
var released := true

func add_inc():
	amount += inc

func clear_amount():
	amount = 0.0
	
func set_amount(amt):
	amount = amt
	
func get_amount():
	return amount

func release():
	released = true
	
func hold():
	released = false
	
func is_released():
	return released

func _on_body_entered(body: Node) -> void:
	if (body.name == "Ball"):
		body.apply_impulse(Vector2(linear_velocity.x * 10, linear_velocity.y * 10))
