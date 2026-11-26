extends EnemiesLogicParentScript

@onready var attack_logic_nagonford_script: Node2D = %AttackLogicNagonFord
@onready var animation_logic_nagonford: Node2D = %AnimationLogicNagonFord

func _ready() -> void:
	animation_logic_nagonford.connect("the_death_animation_has_just_finished", the_death_animation_has_just_finished)


func receive_the_gravity_logic_data(applied_gravity: Vector2) -> void:
	velocity.y += applied_gravity.y

func send_amount_of_damage(amount_damage: float) -> void:
	life_system_enemy.take_damage(amount_damage)

func the_death_animation_has_just_finished() -> void:
	queue_free()
