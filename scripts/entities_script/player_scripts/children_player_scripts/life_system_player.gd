extends  LogicLifeSystemEntity

func _ready() -> void:
	invulnerability_timer.connect("timeout", the_entity_is_no_longer_invincible)
	

func the_entity_is_no_longer_invincible(): 
	if the_entity_is_invincible == true:
		the_entity_is_invincible = false
