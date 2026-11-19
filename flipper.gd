class_name Flipper extends StaticBody2D

var amount := 0.0
var inc := 0.2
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
