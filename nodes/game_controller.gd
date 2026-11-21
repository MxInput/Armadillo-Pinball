extends Node

enum States {NOT_IN_PLAY, IN_PLAY, ACTIVE}

var state : States = States.NOT_IN_PLAY

@export var timer : Timer
@export var time_display : RichTextLabel

func push_out():
	state = States.IN_PLAY
	
func lost_ball():
	state = States.NOT_IN_PLAY
	
func ring():
	state = States.ACTIVE
	
	timer.start()
	time_display.visible = true
	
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
			
func _on_timer_timeout() -> void:
	push_out()
	
	time_display.visible = false
