extends Node
class_name Pathfinding

@export var occupancy: Occupancy

@onready var basic_pathfinding = $BasicPathfinding

func find_path(unit: Unit, end: Vector2i) -> PackedVector2Array:
	var movement: MovementRange = compute_movement_range(unit)
	return find_path_with_range(movement, unit.grid_position, end)

func find_path_with_range(movement: MovementRange, start: Vector2i, end: Vector2i) -> PackedVector2Array:
	if can_end_on(end):
		return movement.reconstruct_range_path(start, end)
	return []
	
func compute_movement_range(unit: Unit) -> MovementRange:
	return basic_pathfinding.compute_movement_range(unit.grid_position, unit.move_range, unit.direction, null)

func can_end_on(cell: Vector2i) -> bool:
	return occupancy.unit_alignment(cell) == UnitAlignment.Type.NONE
