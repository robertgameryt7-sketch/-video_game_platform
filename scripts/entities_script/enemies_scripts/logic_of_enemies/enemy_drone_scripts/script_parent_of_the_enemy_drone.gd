extends EnemiesLogicParentScript


@onready var animation_logic_drone_script: Node2D = %AnimationLogicDrone
@onready var movement_logic_enemy: Node2D = %MovementLogicEnemies

func _ready() -> void:
	animation_logic_drone_script.connect("the_drone_explosion_animation_has_just_finished", destroy_drone_after_the_explosion_animation)
	movement_logic_enemy.connect("send_enemy_target_movement", perform_movement_received_from_the_enemy)

# Funciones dedicadas a realizar la logica de daño recibido del Drone
func destroy_drone_after_the_explosion_animation() -> void:
	queue_free()

func  perform_movement_received_from_the_enemy(calculated_velocity: Vector2) -> void:
	velocity = calculated_velocity
