extends Node
class_name CombatService

@export var pathfinding: Pathfinding
@export var occupancy: Occupancy

var grid_utils := GridUtils.new()


func get_all_units_in_range(active_unit: Unit) -> Array[Vector2i]:
	var units_in_range: Array[Vector2i]
	for unit in occupancy.get_blocking_units(active_unit):
		if grid_utils.distance(active_unit.grid_position, unit) <= active_unit.attack_range:
			units_in_range.append(unit)
	return units_in_range
