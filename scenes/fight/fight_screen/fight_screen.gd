extends CanvasLayer

@onready var enemy_progress_bar: ProgressBar = %EnemyProgressBar
@onready var enemy_health_label: Label = %EnemyHealthLabel
@onready var player_progress_bar: ProgressBar = %PlayerProgressBar
@onready var player_health_label: Label = %PlayerHealthLabel
@onready var basic_attack_panel: BasicAttack = %BasicAttack

@export var enemy_health: int = 20
@export var player_health: int = 20

func _ready() -> void:
    enemy_progress_bar.max_value = enemy_health
    player_progress_bar.max_value = player_health
    update_enemy_health_bar()
    update_player_health_bar()

    basic_attack_panel.dice_dropped.connect(_on_basic_attack_dice_dropped)

func _on_basic_attack_dice_dropped(dice_value: int) -> void:
    enemy_health -= dice_value
    update_enemy_health_bar()

func update_enemy_health_bar() -> void:
    enemy_progress_bar.value = enemy_health
    enemy_health_label.text = str(enemy_health) + "/" + str(int(enemy_progress_bar.max_value))

func update_player_health_bar() -> void:
    player_progress_bar.value = player_health
    player_health_label.text = str(player_health) + "/" + str(int(player_progress_bar.max_value))