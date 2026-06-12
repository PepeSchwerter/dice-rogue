extends Node2D

@onready var visuals: Node2D = $Visuals
@onready var key_text_component: Node2D = $KeyTextComponent

@onready var dialog_component: DialogComponent = $DialogComponent
@export var invert_direction: bool = false

func _ready() -> void:
	if invert_direction:
		visuals.scale.x = -1
	dialog_component.interactable.connect(on_dialog_interactable)
	dialog_component.uninteractable.connect(on_dialog_uninteractable)
	dialog_component.dialog_started.connect(on_dialog_started)

func on_dialog_interactable() -> void:
	key_text_component.visible = true

func on_dialog_uninteractable() -> void:
	key_text_component.visible = false

func on_dialog_started() -> void:
	key_text_component.visible = false
