extends Node2D

@onready var player_camera: Camera2D = $"../Camera2D"
@onready var tile_map_layer_level: TileMapLayer = $"../../../../LayersLevel/BackgroundLayer"

#signal send_all_camera_boundaries_to_the_parent_script(limit_of_the_camara_left: int, limit_of_the_camara_top: int, limit_of_the_camara_right: int, limit_of_the_camera_bottom: Vector2)

#var rect: Rect2i = tile_map_layer_level.get_used_rect()

#var cell_size: Vector2i = tile_map_layer_level.tile_set.tile_size
#var map_scale: Vector2 = tile_map_layer_level.scale

#var map_pos: Vector2 = tile_map_layer_level.global_position

#func store_all_camera_limits_to_send() -> void:
#	var limit_l =  map_pos.x + (rect.position.x * cell_size.x * map_scale.x)
#	var limit_t = map_pos.y + (rect.position.y* cell_size.y * map_scale.y)
#	var limit_r = map_pos.x + ((rect.position.x + rect.size.x) * cell_size.x * map_scale.x)
#	var limit_b = map_pos.y + ((rect.position.y + rect.size.y) * cell_size.y* map_scale.y)
#	emit_signal("send_all_camera_boundaries_to_the_parent_script", limit_l, limit_t, limit_r, limit_b)

#func _ready() -> void:
	#if not tile_map_layer_level:
	#	print("No se ha asignado ningún tile_map_layer a la escena actual")
	#else:
	#	store_all_camera_limits_to_send()
