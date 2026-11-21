extends RichTextLabel

func _process(delta: float) -> void:
	global_position.y -= 1
	
	if (get_theme_color("default_color").a > 0):
		add_theme_color_override("default_color", Color(get_theme_color("default_color").r, get_theme_color("default_color").g, get_theme_color("default_color").b, get_theme_color("default_color").a - 0.02))
	else:
		queue_free()
