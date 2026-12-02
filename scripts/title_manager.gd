extends Node

@export var game : PackedScene

@export var tutorial_menu : TextureRect

@export var collection_menu : TextureRect
@export var animal_holder : VBoxContainer

@export var vis_pos : Vector2
@export var invis_pos : Vector2

@export var animal_temp : PackedScene

var tween : Tween

@export var button_sfx : AudioStreamPlayer

@export var score : RichTextLabel

func _on_start_button_down() -> void:
	button_sfx.play()
	get_tree().change_scene_to_packed(game)

func _ready() -> void:
	if (Animals.high_score == null):
		score.visible = false
	else:
		score.text = "High Score: " + str(Animals.high_score) + "\nScore Last Game: " + str(Animals.last_score)
		
	for animal in Animals.animal_dict["animals"]:
		var new_animal = animal_temp.instantiate()
		
		animal_holder.add_child(new_animal)
		
		if (animal.unlocked):
			new_animal.get_child(0).text = animal.name
		else:
			new_animal.get_child(0).text = "Not Found"
			
		new_animal.name = animal.name
	
func _on_collection_button_down() -> void:
	button_sfx.play()
	
	if tween and tween.is_valid():
		tween.kill()

	tween = create_tween()
	tween.tween_property(collection_menu, "global_position", vis_pos, 0.2)

func _on_back_btn_button_down() -> void:
	button_sfx.play()
	
	if tween and tween.is_valid():
		tween.kill()

	tween = create_tween()
	tween.tween_property(collection_menu, "global_position", invis_pos, 0.2)

func _on_tutorial_button_down() -> void:
	button_sfx.play()
	
	if tween and tween.is_valid():
		tween.kill()

	tween = create_tween()
	tween.tween_property(tutorial_menu, "global_position", vis_pos, 0.2)

func _on_back_tutorial_btn_button_down() -> void:
	button_sfx.play()
	
	if tween and tween.is_valid():
		tween.kill()

	tween = create_tween()
	tween.tween_property(tutorial_menu, "global_position", invis_pos, 0.2)
