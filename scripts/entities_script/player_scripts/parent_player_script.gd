extends CharacterBody2D

signal player_just_fired_a_bullet(pos: Vector2, dir: Vector2)
signal new_player_animation_due_to_movement_change(new_animation: String, pos: Vector2)

@onready var move_logic_player: Node2D = %MoveLogicPlayer
@onready var gravity_logic_player_script: Node2D = %GravityLogicPlayer
@onready var attack_logic_player_script: Node2D = %AttackLogicPlayer
@onready var lifes_logic_player: Node2D = $ %LifesLogicPlayer

var previous_player_position: Vector2

func _ready() -> void:
	move_logic_player.connect("velocity_computed", move_the_player)
	move_logic_player.connect("calculated_jump", get_player_jump)
	gravity_logic_player_script.connect("apply_gravity_player", apply_gravity_player)
	attack_logic_player_script.connect("attack_warning_from_player", response_to_having_fired_a_bullet_from_the_player)
	lifes_logic_player.connect("health_changed", the_player_life_has_changed)
	lifes_logic_player.connect("the_entity_has_just_died", player_just_died)

# Respuestas acercas del movimiento del jugador de parte de los scripts de parent_player_script
func move_the_player(target_velocity) -> void:
	velocity.x = target_velocity.x

func get_player_jump(vector_jump_player) -> void:
	velocity.y = vector_jump_player.y

func apply_gravity_player(gravity) -> void:
	velocity.y += gravity.y 

# Función dedicada a observar los movimientos del jugador para ordenar a sus hijso a realizar sus respectivas responsabilidades
func player_movement_observer():
	if previous_player_position.x != position.x:
		emit_signal("new_player_animation_due_to_movement_change", "Walk", position)
		previous_player_position.x = position.x
	else:
		emit_signal("new_player_animation_due_to_movement_change", "Idle", position)
	if not is_on_floor():
		emit_signal("new_player_animation_due_to_movement_change", "Jump", position)

# Respuesta acerca del aviso del script hijo player_attack_logic hacia el lanzado de una bala
func response_to_having_fired_a_bullet_from_the_player() -> void:
	emit_signal("player_just_fired_a_bullet", position, get_local_mouse_position().normalized())

func received_damage(amount: int) -> void:
	lifes_logic_player.take_damage(amount)

func the_player_life_has_changed(current_health: int, max_health) -> void:
	print("El jugador acaba de recibir vida", current_health, max_health)

func player_just_died() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED

func _physics_process(_delta: float) -> void:
	move_and_slide()
	player_movement_observer()
