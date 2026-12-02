extends Node

@export var game : PackedScene

func _on_start_button_down() -> void:
	get_tree().change_scene_to_packed(game)
