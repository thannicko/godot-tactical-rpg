extends Node
class_name GridMovement

signal started(move_dir: Vector2)
signal turned(new_direction: Vector2)
signal done()

@export var unit: Unit
@export var raycast: RayCast2D
@export var grid: Grid

var inputs = {
	"right": Vector2.RIGHT,
	"left": Vector2.LEFT,
	"up": Vector2.UP,
	"down": Vector2.DOWN
}

var percent_moved_to_next_tile: float = 0.0
var moving := false
var current_dir : String = ""
var initial_position := Vector2.ZERO
var queued_moves: Array[String] = []

func _ready() -> void:
	unit.position = unit.position.snapped(grid.tile_size_vector)
	unit.position -= grid.tile_size_vector / 2
	unit.grid_position = grid.map_to_grid(unit.position)
	update_dir("down")


func _physics_process(delta: float) -> void:
	if moving:
		move(queued_moves.front(), delta)
		return
	
	if unit.can_move:
		queue_user_input_if_movable()
	
	if not queued_moves.is_empty():
		update_dir(queued_moves.front())
		move(queued_moves.front(), delta)


func queue_user_input_if_movable() -> void:
	for dir in inputs.keys():
		if Input.is_action_pressed(dir):
			if can_move(dir):
				queued_moves.clear() # We only react to latest user input
				queued_moves.append(dir)
				return
			else:
				update_dir(dir)
				turned.emit(inputs[dir])


func can_move(dir):
	raycast.target_position = inputs[dir] * grid.tile_size
	raycast.force_raycast_update()
	return !raycast.is_colliding()


func update_dir(dir):
	unit.direction = inputs[dir]
	raycast.target_position = inputs[dir] * grid.tile_size

	
func move(dir, delta):
	if not moving:
		started.emit(unit.direction)
		initial_position = unit.position
		moving = true
	current_dir = dir
	percent_moved_to_next_tile += unit.walk_speed * delta
	if percent_moved_to_next_tile >= 1.0:
		unit.position = initial_position + inputs[dir] * grid.tile_size
		unit.grid_position = grid.map_to_grid(unit.position)
		percent_moved_to_next_tile = 0.0
		moving = false
		queued_moves.pop_front() 
		done.emit()
	else:
		unit.position = initial_position + (inputs[dir] * grid.tile_size * percent_moved_to_next_tile)
