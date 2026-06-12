extends CharacterBody2D

@onready var velocity_component: VelocityComponent = $Components/VelocityComponent
@onready var visuals: Node2D = $Visuals
@onready var sprites: AnimatedSprite2D = $Visuals/Sprites
@onready var run_particles: GPUParticles2D = $Visuals/RunParticles

var can_move: bool = true

func _ready():
	GameEvents.stop_player_movement.connect(on_stop_player_movement)
	GameEvents.resume_player_movement.connect(on_resume_player_movement)

func _process(_delta):
	var movement_vector = get_movement_vector()

	if can_move:
		velocity_component.accelerate_in_direction(movement_vector)
		velocity_component.move(self)

		var move_sign = sign(movement_vector.x)
		if move_sign != 0: visuals.scale = Vector2(move_sign, 1)
	else:
		movement_vector = Vector2.ZERO

	if movement_vector.x != 0 or movement_vector.y != 0:
		sprites.play("run")
		run_particles.emitting = true
	else:
		sprites.play("idle")
		run_particles.emitting = false

func get_movement_vector() -> Vector2:
	var x_input = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	var y_input = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	return Vector2(x_input, y_input).normalized()

func on_stop_player_movement() -> void:
	can_move = false
	velocity_component.desaccelerate()

func on_resume_player_movement() -> void:
	can_move = true