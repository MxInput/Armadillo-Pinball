extends Node

@export var red : Color
@export var yellow : Color
@export var green : Color

var gradient := Gradient.new()

@onready var sparkles := get_children()

func _ready() -> void:
	var gradient_data := {
	0.0: red,
	0.5: yellow,
	1.0: green,
	}

	gradient.offsets = gradient_data.keys()
	gradient.colors = gradient_data.values()

	var total = sparkles.size()
	var count = 1
	
	for sparkle in sparkles:
		sparkle.modulate = gradient.sample(float(count)/total)
		count += 1
