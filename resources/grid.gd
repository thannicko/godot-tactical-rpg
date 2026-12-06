extends Resource
class_name Grid

@export var tile_size: int = 16

var tile_size_vector := Vector2(tile_size, tile_size)

func map_to_grid(map_position: Vector2) -> Vector2i:
	return (map_position / tile_size).floor()

func grid_to_map(grid: Vector2i) -> Vector2:
	return Vector2(grid) * tile_size
