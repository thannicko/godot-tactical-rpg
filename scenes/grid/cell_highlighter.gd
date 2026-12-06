extends Node
class_name CellHighlighter

@export var overlay: TileMapLayer
@export var tile_map_tileset_id: int = 1
@export var tile_map_coordinates: Vector2i

func highlight(path: Array) -> void:
	clear()
	for cell in path:
		overlay.set_cell(cell, tile_map_tileset_id, tile_map_coordinates)


func clear() -> void:
	overlay.clear()
