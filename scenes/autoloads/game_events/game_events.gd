extends Node

signal stop_player_movement
signal resume_player_movement

func emit_stop_player_movement() -> void:
    stop_player_movement.emit()

func emit_resume_player_movement() -> void:
    resume_player_movement.emit()