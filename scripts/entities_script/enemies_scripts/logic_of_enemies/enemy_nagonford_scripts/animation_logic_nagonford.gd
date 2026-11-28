extends Node2D

@warning_ignore("unused_signal")
signal the_damage_animation_received_has_just_started
signal the_animation_of_damage_received_just_finished
signal the_death_animation_has_just_finished()

@onready var animated_sprite_2d_nagonford: AnimatedSprite2D = %AnimatedSprite2DNagonFord
@onready var movement_logic_enemy: Node2D = %MovementLogicEnemies
@onready var detection_logic_enemy: Node2D = %DetectionLogicNagonFord
@onready var attack_logic_nagonford: Node2D = %AttackLogicNagonFord
@onready var life_system_enemy: Node2D = %LifeSystemEnemies

var enemy_animation = {
	1: "Idle",
	2: "Walk",
	3: "DamageReceived",
	4: "Dead"
}

var current_enemy_animation: int = 1:
	set(new_animation_of_the_enemy):
		if new_animation_of_the_enemy != current_enemy_animation:
			current_enemy_animation = new_animation_of_the_enemy 
			change_enemy_animation(new_animation_of_the_enemy)

var the_enemy_is_attacking: bool = false:
	set(new_boolean_value):
		if new_boolean_value != the_enemy_is_attacking:
			the_enemy_is_attacking = new_boolean_value
			print(new_boolean_value)

# Esta variable booleana sirve para detectar si el enemigo se encuentre herido en ese preciso momento para que según la logica del script
# Podemos verificar si el enemigo se encuentre herido.
var the_enemy_is_wounded: bool = false

# Esta variable booleana sirve para detectarx si el enemigo se encuentra en el estado de muerto, en este preciso momento para que segun la logica del Script. Podamos verificar si el enemigo se encuentra herido.

var the_enemy_just_died: bool = false

var enemy_pursuing_entity: bool = false:
	set(new_boolean_value):
		enemy_pursuing_entity = is_enemy_pursuing_entity(enemy_pursuing_entity, new_boolean_value)

func _ready() -> void:
	movement_logic_enemy.connect("send_enemy_target_movement", perform_the_player_animation_logic)
	animated_sprite_2d_nagonford.connect("animation_finished", the_enemy_animation_has_just_finished)
	detection_logic_enemy.connect("an_entity_has_just_been_registered", the_enemy_can_chase_the_entity)
	detection_logic_enemy.connect("the_entity_has_just_withdrawn_from_the_collision_area", the_enemy_cannot_chase_the_entity)
	life_system_enemy.connect("damage_was_done_to_the_entity", the_enemy_just_lost_a_life)
	attack_logic_nagonford.connect("attack_started", the_enemy_has_just_attacked)
	attack_logic_nagonford.connect("attack_ended", func() -> void: the_enemy_is_attacking = false)
	life_system_enemy.connect("the_entity_has_just_died", func() -> void: the_enemy_just_died = start_death_animation(true))

# !(Realmente no se si es la mejor practica para realizar)
# Esta función se dedica a modificar la variable global enemy_pursuing_entity dependiendo del valor el cual utilice retornandola y cambiandola su valor de manera global dentro de todo el script.

func is_enemy_pursuing_entity(actual_value_variable: bool, new_value_variable: bool):
	actual_value_variable = new_value_variable
	return actual_value_variable

# Esta función se encarga de verificar si el enemigo se encuentra persiguiendo a una entidad.
# Modifica la variable "enemy_pursuing_entity" volviendola true.

func the_enemy_can_chase_the_entity() -> void:
	enemy_pursuing_entity = true

# Esta función sirve para verificar si el enemigo no puede persiguir a la entidad
# Modifica la variable "enemy_pursuing_entity"  a false
# Verifica si alguna animación la cual mantiene al personaje quieto acaba de finalizar.
# Si es así coloca a la variable "current_enemy_animation" al valor 1. El cual es el valor de "Idle" (Mantenerse en su misma posición)

func the_enemy_cannot_chase_the_entity() -> void:
	enemy_pursuing_entity = false
	if the_enemy_does_not_finish_its_animation() == false:
		current_enemy_animation = 1

#

func the_enemy_just_lost_a_life() -> void:
	the_enemy_is_wounded = true
	emit_signal("the_damage_animation_received_has_just_started")
	print("La animación de estado herido acaba de iniciar")
	current_enemy_animation = 3

func the_enemy_has_just_attacked() -> void:
	if the_enemy_does_not_finish_its_animation():
		the_enemy_is_attacking = true
		current_enemy_animation = 5
	else:
		return

func start_death_animation(new_boolean_value):
	the_enemy_just_died = new_boolean_value
	change_death_animation()
	return the_enemy_just_died

func change_death_animation() -> void:
	if the_enemy_just_died == true:
		current_enemy_animation = 4

func perform_the_player_animation_logic(calculated_target_movement: Vector2) -> void:
	if the_enemy_does_not_finish_its_animation():
		
		return
	else:
		if calculated_target_movement != Vector2.ZERO:
			current_enemy_animation = 2
			enemy_pursuing_entity = true
			change_the_enemy_focus_on_the_face(calculated_target_movement)
		elif calculated_target_movement == Vector2.ZERO:
			if enemy_pursuing_entity == true:
				current_enemy_animation = 2
			else: 
				current_enemy_animation = 1

# Esta función se encarga revisar si alguno de los tres estados de animación booleanos son verdaderos
# En ese la función retorna true. Lo cual significa que no se puede cambiar la animación.
# Si sucede al contrario la función va a retornar false dando a entender que la animación del enemigo no se encuentra en ninguno de esos estados.

func the_enemy_does_not_finish_its_animation() -> bool:
	if the_enemy_is_wounded or the_enemy_is_attacking or the_enemy_just_died:
		return true
	else:
		return false

# Esta función se encarga de cambiar la orientación del sprite del enemigo dependiendo de donde se encuentre el jugador en las dos dimensiones.

func change_the_enemy_focus_on_the_face(calculated_target_movement) -> void:
	if calculated_target_movement.x > 0:
		animated_sprite_2d_nagonford.flip_h = false
	elif calculated_target_movement.x < 0:
		animated_sprite_2d_nagonford.flip_h = true

# Esta función se encarga de reproducir la nueva animación del enemigo dependiendo del parametro que revisa. 
# El parametro tiene que ser alguna de las 4 animaciones las cuales tiene el enemigo. Además de ser llamado en momentos logicos

func change_enemy_animation(new_animation_of_the_enemy):
	if enemy_animation.has(new_animation_of_the_enemy):
		var name_of_the_animation_which_will_be_played = enemy_animation[new_animation_of_the_enemy] 
		animated_sprite_2d_nagonford.play(name_of_the_animation_which_will_be_played)
		perform_smooth_transition_upon_enemy_animation_change()

# Esta función se encarga de observar, si la animación finaliza es la animación de daño recibido o la de muerte.
# Si ese es el caso va a ejecutar señales para realizar una logica aparte en otro script.

func the_enemy_animation_has_just_finished() -> void:
	if animated_sprite_2d_nagonford.animation == "DamageReceived":
		emit_signal("the_animation_of_damage_received_just_finished")
		the_enemy_is_wounded = false
	elif animated_sprite_2d_nagonford.animation == "Dead":
		emit_signal("the_death_animation_has_just_finished")

# Esta función se  encarga de crear un Tween para realizar un efecto atractivo ante algún cambio de animación del personaje.

func perform_smooth_transition_upon_enemy_animation_change() -> void:
	var tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	animated_sprite_2d_nagonford.scale = Vector2(0.55, 0.66)
	tween.tween_property(animated_sprite_2d_nagonford, "scale", Vector2(0.49, 0.61), 0.15)
