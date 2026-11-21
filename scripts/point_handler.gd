extends Node

@export var point_teller : RichTextLabel
var total_points := 0

func add_points(points):
	total_points += points
	
	point_teller.text = "POINTS: " + str(total_points)
