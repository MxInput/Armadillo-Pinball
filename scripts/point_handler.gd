extends Node

@export var point_teller : RichTextLabel
var total_points := 0

func _ready() -> void:
	var result = "%06d" % 0
	point_teller.text = result
	
func add_points(points):
	total_points += points
	
	var result = "%06d" % total_points
	point_teller.text = result
