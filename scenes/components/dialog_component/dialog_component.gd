extends Area2D
class_name DialogComponent

@export var dialog_box: DialogBox
@export var sprite_frames: SpriteFrames
@export var npc_name: String = "Zapallin"
@export_multiline var dialog: Array[String] = ["Que pasa maestro? Todo bien por aqui"]

signal interactable
signal uninteractable
signal dialog_started
signal dialog_ended

var is_in_dialog: bool = false
var current_dialog_index: int = 0
var fight_screen: PackedScene = preload("res://scenes/fight/fight_screen/fight_screen.tscn")

func _input(event):
	if event.is_action_pressed("interact"):
		if get_overlapping_areas().size() > 0 && !is_in_dialog:
			dialog_box.show_box()
			dialog_box.set_npc_name(npc_name)
			dialog_box.set_dialog(dialog[current_dialog_index])
			dialog_box.set_sprite_frames(sprite_frames)
			dialog_started.emit()
			is_in_dialog = true
			GameEvents.emit_stop_player_movement()
			return

		var has_next_dialog: bool = current_dialog_index < dialog.size() - 1
		if is_in_dialog && has_next_dialog:
			current_dialog_index += 1
			dialog_box.set_dialog(dialog[current_dialog_index])
			dialog_box.show_characters()
			return
			
		if is_in_dialog && !has_next_dialog:
			is_in_dialog = false
			current_dialog_index = 0
			dialog_box.hide_box()
			dialog_ended.emit()
			#GameEvents.emit_resume_player_movement()

			var fight_instance: Node = fight_screen.instantiate()
			await dialog_box.animation_player.animation_finished
			get_tree().current_scene.add_child(fight_instance)
			return

func _on_area_entered(_area: Area2D) -> void:
	interactable.emit()

func _on_area_exited(_area: Area2D) -> void:
	uninteractable.emit()
