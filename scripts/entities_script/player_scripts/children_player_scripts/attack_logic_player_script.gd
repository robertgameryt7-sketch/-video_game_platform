extends Node2D

signal attack_warning_from_player
signal send_player_aiming_direction(player_aiming_direction: Vector2i)

@onready var attack_timer: Timer = %AttackTimer

var player_can_attack: bool = true
var player_has_bullets: bool = false
var player_bullets: int = clamp(100, 0, 100)


func _ready() -> void:
	attack_timer.timeout.connect(player_can_fire_a_shot)

func _process(_delta: float) -> void:
	player_attack_observer()
	player_bullets_observer()
	mouse_movement_verifier()

func player_attack_observer() -> void:
	if Input.is_action_just_pressed("shoot") and attack_timer.time_left:
		if player_can_attack == true:
			print("Jugador acaba de disparar una bala")
			emit_signal("attack_warning_from_player")
			player_can_attack = false
			player_bullets -= 1
		else:
			print("Jugador no puede atacar")

func mouse_movement_verifier():
	var past_movement_of_the_player_mouse: Vector2
	var player_mouse_location: Vector2 = get_local_mouse_position().normalized()
	if past_movement_of_the_player_mouse != player_mouse_location:
		sprite_torso_player_bullet_aiming_logic(player_mouse_location)
		past_movement_of_the_player_mouse = player_mouse_location


func  sprite_torso_player_bullet_aiming_logic(raw_dir: Vector2) -> void:
	var adjusted_dir = Vector2i(round(raw_dir.x), round(raw_dir.y))
	emit_signal("send_player_aiming_direction", adjusted_dir)

func player_bullets_observer() -> void:
	if player_bullets <= 0:
		player_bullets = false
	else:
		player_bullets = true

func player_can_fire_a_shot():
	player_can_attack = true
	#player_attack_observer()
	attack_timer.start()
