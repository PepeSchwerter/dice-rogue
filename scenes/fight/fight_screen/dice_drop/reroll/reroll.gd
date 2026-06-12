class_name Reroll
extends PanelContainer

@export var rerolls = 3

@onready var desc_label: Label = $MarginContainer/VBoxContainer/Label2

func _ready() -> void:
    update_desc()

func _can_drop_data(_at_position: Vector2, _data: Variant) -> bool:
    return rerolls > 0

func _drop_data(_at_position: Vector2, data: Variant) -> void:
    var current_value = data.value
    while true:
        var new_value = randi_range(1, 6)
        if new_value != current_value:
            data.update_value(new_value)
            update_rerolls(rerolls - 1)
            break

func update_rerolls(new_rerolls: int) -> void:
    rerolls = new_rerolls
    update_desc()
    if rerolls == 0:
        modulate = Color(1, 1, 1, 0.5)

func update_desc() -> void:
    desc_label.text = "Relanza el dado (" + str(rerolls) + ")"