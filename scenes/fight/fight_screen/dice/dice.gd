extends TextureRect

@onready var dice_1_texture: Texture2D = preload("res://assets/ui/dice_1.png")
@onready var dice_2_texture: Texture2D = preload("res://assets/ui/dice_2.png")
@onready var dice_3_texture: Texture2D = preload("res://assets/ui/dice_3.png")
@onready var dice_4_texture: Texture2D = preload("res://assets/ui/dice_4.png")
@onready var dice_5_texture: Texture2D = preload("res://assets/ui/dice_5.png")
@onready var dice_6_texture: Texture2D = preload("res://assets/ui/dice_6.png")

var value: int = 1

func _ready() -> void:
	update_value(randi_range(1, 6))
	update_texture()

func _get_drag_data(_at_position: Vector2) -> Variant:
	var preview = TextureRect.new()
	preview.texture = texture

	var preview_container = Control.new()
	preview_container.add_child(preview)
	preview.position = texture.get_size() / -2
	set_drag_preview(preview_container)

	return self

func update_value(new_value: int) -> void:
	value = new_value
	update_texture()

func update_texture() -> void:
	match value:
		1:
			texture = dice_1_texture
		2:
			texture = dice_2_texture
		3:
			texture = dice_3_texture
		4:
			texture = dice_4_texture
		5:
			texture = dice_5_texture
		6:
			texture = dice_6_texture
