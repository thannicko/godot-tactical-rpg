extends Node
class_name Occupancy

@export var obstacles_layer: TileMapLayer
@export var combatant_nodes: Node

var obstacles: Dictionary[Vector2i, bool] = {}
var combatants: Dictionary[UnitAlignment.Type, CombatantsOccupancy] = {
}

func _ready():
	EventBus.unit_moved.connect(update_units_occupancy)
	for cell in obstacles_layer.get_used_cells():
		if has_obstacles(cell):
			obstacles[cell] = true
	update_units_occupancy()


func update_units_occupancy() -> void:
	combatants.clear()
	for unit: Unit in combatant_nodes.get_children():
		if not combatants.has(unit.alignment):
			combatants[unit.alignment] = CombatantsOccupancy.new()
		combatants[unit.alignment].units[unit.grid_position] = unit


func get_blocking_units(unit: Unit) -> Array[Vector2i]:
	var result: Array[Vector2i] = []
	for alignment in combatants:
		if alignment == unit.alignment: continue
		result.append_array(combatants[alignment].units.keys())
	return result


func has_obstacles(cell: Vector2i) -> bool:
	var data := obstacles_layer.get_cell_tile_data(cell)
	if data:
		return data.get_collision_polygons_count(0)
	else:
		return false


func has_blocking_unit(target: Vector2i, current: Vector2i) -> bool:
	var target_alignment = unit_alignment(target)
	if target_alignment == UnitAlignment.Type.NONE:
		return false
	return unit_alignment(target) != unit_alignment(current)
		

func unit_alignment(cell: Vector2i) -> UnitAlignment.Type:
	for alignment in combatants:
		if combatants[alignment].units.has(cell):
			return alignment
	return UnitAlignment.Type.NONE
