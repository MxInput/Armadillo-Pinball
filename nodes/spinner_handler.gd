extends Node

var spinner_meter := 0
var max := 100
var inc := 10

func _on_spinner_body_entered(body: Node2D) -> void:
	if (spinner_meter < max):
		spinner_meter += inc
		
		if (spinner_meter > max):
			spinner_meter = max
