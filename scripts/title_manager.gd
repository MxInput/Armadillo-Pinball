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

var current_slide := 0

@export var slide1 : Control
@export var slide2 : Control
@export var slide3 : Control
@export var slide4 : Control
@export var slide5 : Control
@export var slide6 : Control
@export var slide7 : Control

@onready var slides := [slide1, slide2, slide3, slide4, slide5, slide6, slide7]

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
	tween.tween_callback(reset_slides)

func reset_slides() -> void:
	var count = 0
	for slide in slides:
		if (count == 0):
			slide.visible = true
		else:
			slide.visible = false
			
		count += 1
		
	current_slide = 0
	
func _on_next_btn_button_down() -> void:
	button_sfx.play()
	
	slides[current_slide].visible = false
	
	current_slide += 1
	if (current_slide >= slides.size()):
		current_slide = 0
		
	slides[current_slide].visible = true

func _on_prev_btn_button_down() -> void:
	button_sfx.play()
	
	slides[current_slide].visible = false
	
	current_slide -= 1
	if (current_slide < 0):
		current_slide = slides.size() - 1
		
	slides[current_slide].visible = true
