extends TextureRect

@export var animation_sprite : AnimatedSprite2D

@export var original_pos := global_position

@export var num_frames := 2
@export var frames : Texture2D

var frame_count = 0

var frames_container := []

@export var timer : Timer

@export var saver_timer : Timer

@export var game_controller : Node

var tween : Tween

@export var spawn_sfx : AudioStreamPlayer
@export var die_sfx : AudioStreamPlayer
@export var save_sfx : AudioStreamPlayer

func _ready() -> void:
	var count = 0
	
	for frame_num in num_frames:
		var current_icon := AtlasTexture.new()
		current_icon.atlas = frames
		
		var region := Rect2()
		var position := Rect2()
		
		region.size = Vector2((frames.get_size().x/num_frames), frames.get_height())
		region.position = Vector2((frames.get_size().x/num_frames) * count, 0)
		current_icon.region = region
		
		frames_container.push_back(current_icon)
		
		count += 1
		
	texture = frames_container[frame_count]	
	
func return_to_begin() -> void:
	global_position = original_pos
	modulate.a = 1
	
func start_animation() -> void:
	timer.start()
	
func display_animation() -> void:
	if (name == "BallLoss"):
		die_sfx.play()
	elif (name == "AnimalActive"):
		spawn_sfx.play()
	elif (name == "BallSave"):
		save_sfx.play()
		
	if (!saver_timer.is_stopped()):
		saver_timer.paused = true
	
	start_animation()
	
	if tween and tween.is_valid():
		tween.kill()

	tween = create_tween()

	tween.tween_property(self, "position", Vector2(32.0, size.y), 0.06)
	tween.tween_callback(animation_sprite.play.bind("default")).set_delay(0.025)
		
func disappear() -> void:
	if tween and tween.is_valid():
		tween.kill()

	tween = create_tween()
	
	tween.tween_property(self, "modulate", Color(modulate.r, modulate.g, modulate.b, 0), 0.06)
	tween.tween_callback(return_to_begin)
	
func _on_timer_timeout() -> void:
	frame_count += 1
	
	if (frame_count >= num_frames):
		frame_count = 0
		
	texture = frames_container[frame_count]
		
	timer.start()

func _on_ball_loss_animation_finished() -> void:
	disappear()

func _on_ball_save_animation_finished() -> void:
	if (saver_timer.paused):
		saver_timer.paused = false
		
	disappear()

func _on_cat_animation_finished() -> void:
	game_controller.unpause()
	
	game_controller.ring()
	disappear()
