class_name AnimatedSprite extends TextureRect

@export var animated_sprite_frames: SpriteFrames
@export var animation_name: StringName = "default"
@export var fps: float
@export var flip_sprite: bool = true

@onready var timer: Timer = $Timer

var current_frame: int = 0

func _ready() -> void:
	flip_h = flip_sprite
	if animated_sprite_frames:
		load_frames(animated_sprite_frames)

func load_frames(frames: SpriteFrames) -> void:
	animated_sprite_frames = frames
	texture = animated_sprite_frames.get_frame_texture(animation_name, current_frame)
	fps = animated_sprite_frames.get_animation_speed(animation_name)
	timer.wait_time = 1.0 / fps
	timer.start()

func _on_timer_timeout() -> void:
	if !animated_sprite_frames: return

	current_frame += 1
	if current_frame >= animated_sprite_frames.get_frame_count(animation_name):
		current_frame = 0
	texture = animated_sprite_frames.get_frame_texture(animation_name, current_frame)
