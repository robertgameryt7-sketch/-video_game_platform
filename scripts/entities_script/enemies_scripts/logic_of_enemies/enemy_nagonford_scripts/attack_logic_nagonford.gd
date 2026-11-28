extends Node2D

signal attack_started
signal attack_ended

enum State  {READY, ATTACKING, COOLDOWN }

const ATTACK_ANIMATION: StringName = &"Attack"
const PLAYER_GROUP: StringName = &"Characters_controlled_by_the_player"

@export var damage: int = 1
@export var attack_range_x: float = 40.00
@export var vertical_tolerance: float = 40.00
@export var hit_frame_start: int  = 2
@export var hit_frame_end: int= 3
@onready var movement_logic_enemy: Node2D = %MovementLogicEnemies
@onready var detection_logic_enemy: DetectionLogicEnemyScript = %DetectionLogicEnemies
@onready var life_system_enemy: Node2D = %LifeSystemEnemies
@onready var animation_sprite_2d: AnimatedSprite2D = %AnimatedSprite2DNagonFord
@onready var area_attack_detection: Area2D =  %AreaAttackDetection
@onready var _cool_down_timer: Timer = %CoolDownTimer

var _state: State = State.READY

var _target_entity: CharacterBody2D = null

var _has_hit_in_this_attack: bool = false

func _ready() -> void:
	area_attack_detection.monitoring = false
	detection_logic_enemy.connect("an_entity_has_just_been_registered", receive_the_data_from_the_target_entity)
	detection_logic_enemy.connect("the_entity_has_just_withdrawn_from_the_collision_area", forget_the_entity_data)
	detection_logic_enemy.connect("an_entity_has_just_entered_the_attack_area", an_entity_has_just_entered_the_collision_range)
	life_system_enemy.connect("damage_was_done_to_the_entity", _on_enemy_hurt)
	animation_sprite_2d.connect("frame_changed", _on_sprite_frame_changed)
	animation_sprite_2d.connect("animation_finished", _on_sprite_animation_finished)
	_cool_down_timer.timeout.connect(_on_cool_down_finished)

func _physics_process(_delta: float) -> void:
	if _state == State.READY and is_target_in_attack_range():
		_start_attack()

# Esta función verifica que si el objetivo de la entidad enemiga (el jugador). Su valor posicional en el Vector2 es menor a 40 en el eje "x" y "y". Para poder retornar True.
# Va a retornar false si no existe ningún valor valido en la variable _target_entity o si no cuimple con los requisitos para poder ser True. (El valor posicional de la entidad sea menor a la posición 40 en el eje "x" y "y"). 

func is_target_in_attack_range() -> bool:
	if not is_instance_valid(_target_entity):
		return false
	var offset: Vector2 = _target_entity.global_position - global_position
	return abs(offset.x) <= attack_range_x and abs(offset.y) <= vertical_tolerance

func _start_attack() -> void:
	_state = State.ATTACKING
	_has_hit_in_this_attack = false
	move_the_enemy_orientation()

func move_the_enemy_orientation() -> void:
	var side: float  = signf(_target_entity.global_position.x - global_position.x)
	animation_sprite_2d.flip_h = true if side != 0.0 else false
	emit_signal("attack_started")
	change_animation_to_attack()

func change_animation_to_attack() -> void:
	animation_sprite_2d.animation = ATTACK_ANIMATION

func _finish_attack() -> void:
	var was_attacking: bool = _state == State.ATTACKING
	area_attack_detection.set_deferred("monitoring", false)
	_state = State.COOLDOWN
	_cool_down_timer.start()
	if was_attacking == true:
		emit_signal("attack_ended");

func receive_the_data_from_the_target_entity(entity: CharacterBody2D) -> void:
	_target_entity = entity

func forget_the_entity_data() -> void:
	_target_entity = null

# Si es que el enemigo recibe daño se cancela lamentablemente el ataque y obliga a esperar el enfriamiento
func _on_enemy_hurt() -> void:
	_finish_attack()

func _on_sprite_frame_changed() -> void:
	if _state != State.ATTACKING or animation_sprite_2d.animation != ATTACK_ANIMATION:
		return
	var inside_hit_windown: bool = animation_sprite_2d.frame >= hit_frame_start and animation_sprite_2d.frame <= hit_frame_end
	area_attack_detection.set_deferred("monitoring", inside_hit_windown)

func _on_sprite_animation_finished():
	if _state == State.ATTACKING and animation_sprite_2d.animation == ATTACK_ANIMATION:
		_finish_attack()

func an_entity_has_just_entered_the_collision_range(entity: CharacterBody2D) -> void:
	if _has_hit_in_this_attack == true or not entity.is_in_group("Characters_controlled_by_the_player"):
		return
	if entity.has_method("received_damage"):
		_has_hit_in_this_attack = true
		entity.received_damage(damage)

func _on_cool_down_finished():
	_state = State.READY
