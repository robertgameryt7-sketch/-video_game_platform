extends Node2D

signal velocity_computed(velocity: Vector2)
signal calculated_jump(velocity: Vector2)
signal player_change_of_address_notice(player_direction_change: bool)


@export var speed := 100
@export var jump_strength := -200


func get_input_movement():
	var input_direction: float = Input.get_axis("left", "right")
	var transform_direction_to_vector: Vector2 = Vector2(input_direction, 0)
	var target_velocity: Vector2 = transform_direction_to_vector * speed
	emit_signal("velocity_computed", target_velocity)
	activate_notify_player_address_change(input_direction)


func activate_notify_player_address_change(current_address_of_the_player: float):
	if current_address_of_the_player < 0:
		emit_signal("player_change_of_address_notice", true)
	else:
		emit_signal("player_change_of_address_notice", false)

func get_player_jump():
	if Input.is_action_just_pressed("jump"):
		var vector_jump_player: Vector2 = Vector2(0, jump_strength)
		emit_signal("calculated_jump", vector_jump_player)

func _physics_process(_delta: float) -> void:
	get_input_movement()
	get_player_jump()
