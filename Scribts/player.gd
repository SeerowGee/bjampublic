extends Sprite2D
@onready var dungeon_floor: TileMapLayer = $"../DungeonFloor"
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D

var is_moving = false

func _ready() -> void:
	animated_sprite_2d.play("idle")

func _physics_process(delta: float) -> void:
	if is_moving == false:
		return
	
	if global_position == animated_sprite_2d.global_position:
		is_moving = false
		return
	animated_sprite_2d.global_position = animated_sprite_2d.global_position.move_toward(global_position, 1)

func _process(delta: float) -> void:
	if is_moving:
		return
	
	if Input.is_action_just_pressed("up"):
		move(Vector2.UP)
	elif Input.is_action_just_pressed("down"):
		move(Vector2.DOWN)
	elif Input.is_action_just_pressed("left"):
		move(Vector2.LEFT)
	elif Input.is_action_just_pressed("right"):
		move(Vector2.RIGHT) 

func move(direction: Vector2i):
	#get current tile vector2i
	var current_tile: Vector2i = dungeon_floor.local_to_map(dungeon_floor.to_local(global_position))
	#get traget tile
	var target_tile: Vector2i = Vector2i(current_tile.x + direction.x, current_tile.y + direction.y)
	#get custom data layer from traget tile
	var tile_data: TileData = dungeon_floor.get_cell_tile_data(target_tile)
	
	if tile_data.get_custom_data("walkable") == false:
		return
	
	if not target_tile in dungeon_floor.get_used_cells():
		return
	
	ray_cast_2d.target_position = direction * 16
	ray_cast_2d.force_raycast_update()
	if ray_cast_2d.is_colliding():
		return
	
	#move player
	is_moving = true
	global_position = dungeon_floor.map_to_local(target_tile)
	animated_sprite_2d.global_position = dungeon_floor.map_to_local(current_tile)
	
