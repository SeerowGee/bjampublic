extends Node
@onready var dungeon_floor: TileMapLayer = %DungeonFloor
var last_tile

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func change_tile(pos):
	last_tile = pos

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
