extends Node
class_name MovementCost

@export var floor_layer: TileMapLayer
@export var default_cost: int = 1
@export var terrain_cost: Dictionary[String, int]


func get_cost(_cell: Vector2i, _profile: MovementProfile) -> int:
	var tile_data = floor_layer.get_cell_tile_data(_cell)
	if tile_data.terrain_set != -1:
		var terrain_name = floor_layer.tile_set.get_terrain_name(tile_data.terrain_set, tile_data.terrain)
		return terrain_cost[terrain_name]
	return default_cost
