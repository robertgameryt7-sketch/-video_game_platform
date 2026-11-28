# Extensión del sistema de vidas y su logica de las entidades para NagonFord.

extends LogicLifeSystemEntity

# Necesitamos el script de animation_logica_nagonford para mandar a llamarla dependiendo de lo que este script necesita avisarle.
@onready var animation_logic_nagonford: Node2D =  %AnimationLogicNagonFord

var the_entity_is_invincible: bool = false

# Esta variable booleana sirve para verificar si el enemigo se encuentra en el estado de invencible actualmente. 
# El estado de invencible sirve para que el jugador no puede matar al enemigo de manera muy rapida. Esperando aproximadamente medio segundo para poder volver a atacarlo.

func  _ready() -> void:
	current_health = max_health
	animation_logic_nagonford.connect("the_damage_animation_received_has_just_started",  the_entity_is_going_to_be_invincible)
	animation_logic_nagonford.connect("the_animation_of_damage_received_just_finished", the_entity_is_no_longer_invincible)

# Esta función se dedica a modificar la variable booleana the_entity_is_invincible a true. Lo cual significa que la entidad acaba de volverse invencible.
# La función es llamada cuando la animación es el estado de herido. Atravez de una señal desde el script  animation_logic_nagonford.

func the_entity_is_going_to_be_invincible() -> void:
	the_entity_is_invincible = true

# Esta función se dedica a modificar la variable booleana de the_entity_is_invincible a false. 
# La función es llamada cuando la animación de estado de herido de la entidad acaba de finalizar por lo tanto la entidad acaba de terminar su tiempo de invencibilidad.

func the_entity_is_no_longer_invincible() -> void:
	the_entity_is_invincible = false

# Esta función booleana tiene el proposito de verificar si la variable is_invincible_the_entity tiene el valor de True lo cual significa que la entidad se encuentra en el estado invencible por lo tanto cierta logica de nuestro script no se puede cumplir.
# Retorna True si lo mencionado anteriormente se acaba de cumplir.
# Retorna false si la variable the_entity_is_invincible tiene un valor de false.

func is_invincible_the_entity() -> bool:
	if the_entity_is_invincible == true:
		return true
	else:
		return false
