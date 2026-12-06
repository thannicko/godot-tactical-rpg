extends RefCounted
class_name GridUtils


## Returns the manhattance distance between 2 coordinates
func distance(start: Vector2i, end: Vector2i) -> int:
	var dist: Vector2i = end - start
	return abs(dist.x) + abs(dist.y)
