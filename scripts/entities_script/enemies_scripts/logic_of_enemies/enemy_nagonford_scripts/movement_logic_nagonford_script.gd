extends MovementLogicEnemies

@onready var life_system_enemy: Node2D = %LifeSystemEnemies
@onready var recovery_from_damage_nagonford: Timer =  %RecoveryFromDamage
@onready var attack_logic_nagonford: Node2D = %AttackLogicNagonFord


var enemy_target_movement: Vector2 = Vector2.ZERO
var the_enemy_is_attacking: bool = false

var the_enemy_cannot_move_when_damaged_it: bool = false:
	set(new_boolean_value):
		the_enemy_cannot_move_when_damaged_it = new_boolean_value
		if new_boolean_value == true:
			set_timer_when_the_enemy_stops()
		else:
			return

func _ready() -> void:
	life_system_enemy.connect("damage_was_done_to_the_entity", stop_the_enemy_movement)
	life_system_enemy.connect("the_entity_has_just_died", stop_the_enemy_movement)
	recovery_from_damage_nagonford.connect("timeout", return_to_normality_the_enemy_movement)
	attack_logic_nagonford.connect("attack_started", func() -> void: the_enemy_is_attacking = true)
	attack_logic_nagonford.connect("attack_ended", func() -> void: the_enemy_is_attacking = false)

# En esta función proccess. Va a dedicarse a llamar cada 60 frames a la función "checker_if_the_enemy_can_move". Para validar si el enemigo se puede mover hacia el jugador. 
# No va a utilizar el parametro "delta". No lo necesitamos.
# Para tener un mayor contexto de porque realizamos esto. Ver la función "checker_if_the_enemy_can_move".

func _process(_delta: float) -> void:
	checker_if_the_enemy_can_move()

@warning_ignore("unused_parameter")
func stop_the_enemy_movement() -> void:
	the_enemy_cannot_move_when_damaged_it = true

func set_timer_when_the_enemy_stops() -> void:
	recovery_from_damage_nagonford.start()

func return_to_normality_the_enemy_movement() -> void:
	the_enemy_cannot_move_when_damaged_it = false

# Esta función se dedica revisar atravez de las dos variables booleana y una mandada hacia una función del script attack_logic_nagonford, "is_target_in_attack_range", la cual de igual manera va a retornar un valor booleano. 
# Si el valor de las tres variables son "True".
# Va a ejecutar a la función  "logic_for_stopping_the_enemy_movement". La cual detiene el movimiento del enemigo dando a entender que ya no esta persiguiendo al enemigo. (Para más información ver la función logic_for_stopping_the_enemy_movement)
# Si no es el caso va a ejecutar la función "move_nagonford_towards_the_player". La cual va a mover al enemigo según el calculo desde la posición del enemigo a la posición del jugador(Persiguirlo para atacarlo). (Para más información ver la función move_nagonford_towards_the_player)

func checker_if_the_enemy_can_move() -> void:
	if the_enemy_cannot_move_when_damaged_it == true or the_enemy_is_attacking == true or attack_logic_nagonford.is_target_in_attack_range():
		logic_for_stopping_the_enemy_movement()
	else:
		move_nagonford_towards_the_player()

func logic_for_stopping_the_enemy_movement() -> void:
	enemy_target_movement = Vector2.ZERO
	send_the_calculated_speed(enemy_target_movement)

func move_nagonford_towards_the_player() -> void:
	if parent_script_enemy != null and is_instance_valid(parent_script_enemy):
		var current_velocity = parent_script_enemy.velocity
		logic_calculates_of_the_enemy_objective_movement(current_velocity)

func logic_calculates_of_the_enemy_objective_movement(current_velocity) -> void:
	if target_entity and is_instance_valid(target_entity):
		var direction_x = sign(target_entity.global_position.x - global_position.x) 
		if direction_x != 0:
				current_velocity.x = direction_x * speed_of_the_enemy
		else:
				current_velocity.x = 0.0
	else:
			current_velocity.x = 0.0
	enemy_target_movement = Vector2(current_velocity.x, 0)
	send_the_calculated_speed(enemy_target_movement)

func send_the_calculated_speed(calculated_target_movement) -> void:
	emit_signal("send_enemy_target_movement", calculated_target_movement)
