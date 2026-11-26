extends Node2D
class_name BulletThrownParentScript

@onready var trigger_collision_logic_bullet_thrown: Node2D = $BulletThrownLogicScripts/TriggerCollisionLogicBulletThrown
@onready var sprite_2d_bullet: AnimatedSprite2D = %AnimatedSprite2D

@export var bullet_speed: float = 200.0
@export var distance_from_the_player_and_the_shot: float = 10.00

var direction: Vector2

func _ready() -> void:
	trigger_collision_logic_bullet_thrown.connect("the_bullet_just_hit_an_entity", the_bullet_just_hit_an_entity)

func setup(pos: Vector2, dir: Vector2) -> void:
	position = pos + dir * distance_from_the_player_and_the_shot
	direction = dir

func _physics_process(delta: float) -> void:
	transform_properties_of_the_bullet_when_launched()
	position += direction * bullet_speed * delta

func transform_properties_of_the_bullet_when_launched():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2)


func  the_bullet_just_hit_an_entity():
	queue_free()
