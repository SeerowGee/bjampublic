extends Node2D
@onready var dungeon_floor: TileMapLayer = $"../DungeonFloor"


func _process(delta: float) -> void:
	if Input.is_action_pressed("up"):
		move(Vector2.UP)
	elif Input.is_action_pressed("down"):
		move(Vector2.DOWN)
	elif Input.is_action_pressed("left"):
		move(Vector2.LEFT)
	elif Input.is_action_pressed("right"):
		move(Vector2.RIGHT) 

func move(direction: Vector2i):
	#get current tile vector2i
	var current_tile: Vector2i = dungeon_floor.local_to_map(global_position)
	#get traget tile
	var target_tile: Vector2i = Vector2i(current_tile.x + direction.x, current_tile.y + direction.y)
	#get custom data layer from traget tile
	var tile_data: TileData = dungeon_floor.get_cell_tile_data(target_tile)
	prints(target_tile, global_position)
	if tile_data.get_custom_data("walkable") == false:
		return
	#move player
	global_position = dungeon_floor.map_to_local(target_tile)
	
