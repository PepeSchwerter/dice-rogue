class_name BasicAttack
extends PanelContainer

signal dice_dropped(dice_value: int)

func _can_drop_data(_at_position: Vector2, _data: Variant) -> bool:
	return true

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	data.get_parent().remove_child(data)
	dice_dropped.emit(data.value)