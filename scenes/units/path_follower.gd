extends Node
class_name PathFollower

signal path_followed()

@export var movement: GridMovement

var delta_to_input = {
	Vector2.RIGHT: "right",
	Vector2.LEFT: "left",
	Vector2.UP: "up",
	Vector2.DOWN: "down"
}


func follow(path: PackedVector2Array) -> void:
	for dir in to_move_directions(path):
		movement.queued_moves.append(dir)
		await movement.done
	path_followed.emit()
	


func to_move_directions(path: PackedVector2Array) -> Array[String]:
	var directions: Array[String] = []
	for i in range(0, path.size() - 1):
		var delta = path[i+1] - path[i] 
		if delta_to_input.has(delta):
			directions.append(delta_to_input[delta])
	return directions
