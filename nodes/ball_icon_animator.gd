extends TextureRect

@export var num_frames := 7
@export var all_ball_icon : Texture2D

var frame_count = 0

var ball_icons := []

@export var timer : Timer

func _ready() -> void:
	var count = 0
	for frame_num in num_frames:
		var current_icon := AtlasTexture.new()
		current_icon.atlas = all_ball_icon
		
		var region := Rect2()
		var position := Rect2()
		
		region.size = Vector2((all_ball_icon.get_size().x/num_frames), 49)
		region.position = Vector2((all_ball_icon.get_size().x/num_frames) * count, 0)
		current_icon.region = region
		
		ball_icons.push_back(current_icon)
		
		count += 1
		
	texture = ball_icons[frame_count]	

func show_loss() -> void:
	timer.start()
	
func _on_timer_timeout() -> void:
	frame_count += 1
	
	if (frame_count >= num_frames):
		return
		
	texture = ball_icons[frame_count]
		
	timer.start()
