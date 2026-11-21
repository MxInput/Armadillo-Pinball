extends Node2D

@export var points : int

var point_handler : Node

@export var points_template : PackedScene

func _ready() -> void:
	point_handler = get_parent().find_child("PointHandler")
	
func _on_bumper_body_body_entered(body: Node) -> void:
	if (body.name == "Ball"):
		var points_display = points_template.instantiate()
		get_parent().add_child(points_display)
		points_display.global_position = global_position
		
		points_display.text = str(points)
		
		point_handler.add_points(points)
