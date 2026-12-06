extends RefCounted
class_name MovementRange

## A dictionary of reachable cells and the lowest cost to get there
var cost_so_far: Dictionary[Vector2i, int] = {}

## A dictionary of reachable cells and the cell we came from
## Useful in reconstructing the path
var came_from: Dictionary[Vector2i, Vector2i] = {}


func reconstruct_range_path(start: Vector2i, goal: Vector2i) -> Array[Vector2i]:
	if not came_from.has(goal):
		return []

	var path: Array[Vector2i] = []
	var current := goal

	while current != start:
		path.push_front(current)
		current = came_from[current]

	path.push_front(start)
	return path
