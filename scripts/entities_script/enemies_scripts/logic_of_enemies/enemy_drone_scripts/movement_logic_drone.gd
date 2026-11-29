extends MovementLogicEnemies

var calculated_velocity = Vector2.ZERO

func _ready() -> void:
	detection_logic_enemy.the_drone_is_going_to_explode.connect(stop_the_enemy_movement_thanks_to_its_explosion)

func _physics_process(_delta: float) -> void:
	send_the_enemy_movement_towards_the_encountered_entity()

func send_the_enemy_movement_towards_the_encountered_entity() -> void:
	if target_entity != null and is_instance_valid(target_entity):
		var direction: Vector2 = (target_entity.global_position - global_position).normalized()
		calculated_velocity = direction * speed_of_the_enemy 
		send_enemy_target_movement.emit(calculated_velocity)

func stop_the_enemy_movement_thanks_to_its_explosion() -> void:
	calculated_velocity = Vector2.ZERO
	emit_signal("send_enemy_target_movement", calculated_velocity)
