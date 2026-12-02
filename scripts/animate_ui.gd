extends TextureRect

@export var num_frames := 2
@export var frames : Texture2D

var frame_count = 0

var frames_container := []

@export var timer : Timer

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
	start_animation()

func start_animation() -> void:
	timer.start()
	
func _on_timer_timeout() -> void:
	frame_count += 1
	
	if (frame_count >= num_frames):
		frame_count = 0
		
	texture = frames_container[frame_count]
		
	timer.start()
