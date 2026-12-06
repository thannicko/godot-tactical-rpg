extends Node
class_name BasicPathfinding

@export var grid: Grid
@export var occupancy: Occupancy
@export var movement_cost: MovementCost

var astar := AStarGrid2D.new()

func _ready() -> void:
	astar.region = Rect2i(Vector2i.ZERO, Vector2i(1280, 720))
	astar.cell_size = Vector2(grid.tile_size, grid.tile_size)
	astar.offset = Vector2(grid.tile_size, grid.tile_size) / 2.0
	astar.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar.default_estimate_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	astar.update()
	for cell in occupancy.obstacles:
		astar.set_point_solid(cell, true)


func find_path(start: Vector2i, end: Vector2i) -> PackedVector2Array:
	var path = astar.get_id_path(start, end)
	return path


func enable_obstacles(obstacles: Array[Vector2i], enabled: bool) -> void:
	for obstacle in obstacles:
		astar.set_point_solid(obstacle, enabled)


func compute_movement_range(
		start: Vector2i,
		move_points: int,
		direction: Vector2i,
		profile: MovementProfile) -> MovementRange:
	var frontier: Array[Vector2i] = [start]
	var result := MovementRange.new()
	result.cost_so_far = { start: 0 }
	result.came_from = { start: start }

	while not frontier.is_empty():
		var current := pop_lowest_cost_cell(frontier, result.cost_so_far)
		var ORTHOGONAL_NEIGHBORS: Array[Vector2i] = [
			direction, # Prioritize the facing direction
			Vector2i.RIGHT,
			Vector2i.LEFT,
			Vector2i.DOWN,
			Vector2i.UP,
		]
		for offset in ORTHOGONAL_NEIGHBORS:
			var next := current + offset

			if not astar.is_in_boundsv(next):
				continue
			if not can_enter_cell(next, start):
				continue

			var next_cost: int = int(result.cost_so_far[current]) + movement_cost.get_cost(next, profile)
			if next_cost > move_points:
				continue

			if not result.cost_so_far.has(next) or next_cost < int(result.cost_so_far[next]):
				result.cost_so_far[next] = next_cost
				result.came_from[next] = current
				if not frontier.has(next):
					frontier.append(next)

	return result


func pop_lowest_cost_cell(frontier: Array[Vector2i], cost_so_far: Dictionary) -> Vector2i:
	var best_index := 0
	var best_cost := int(cost_so_far[frontier[0]])

	for index in range(1, frontier.size()):
		var cell := frontier[index]
		var cost := int(cost_so_far[cell])
		if cost < best_cost:
			best_cost = cost
			best_index = index

	return frontier.pop_at(best_index)


func can_enter_cell(cell: Vector2i, moving_unit: Vector2i) -> bool:
	if not astar.is_in_boundsv(cell): return false
	if astar.is_point_solid(cell): return false
	if occupancy.has_blocking_unit(cell, moving_unit): return false
	return true
