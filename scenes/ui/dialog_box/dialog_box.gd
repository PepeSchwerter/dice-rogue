class_name DialogBox extends CanvasLayer

@onready var npcname: Label = %NPCName
@onready var dialog: RichTextLabel = %Dialog
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animated_sprite: AnimatedSprite = %AnimatedSprite
@onready var character_speed := 0.04

func set_npc_name(name_text: String) -> void:
	npcname.text = name_text

func set_dialog(dialog_text: String) -> void:
	dialog.text = dialog_text
	dialog.visible_characters = 0
		
func set_sprite_frames(sprite_frames: SpriteFrames) -> void:
	animated_sprite.load_frames(sprite_frames)

func show_box() -> void:
	visible = true
	animation_player.play("in")
	await animation_player.animation_finished
	show_characters()

func hide_box() -> void:
	animation_player.play("out")
	await animation_player.animation_finished
	visible = false

func show_characters() -> void:
	var total_characters: int = dialog.get_total_character_count()
	for i in range(total_characters):
		dialog.visible_characters += 1
		await get_tree().create_timer(character_speed).timeout
