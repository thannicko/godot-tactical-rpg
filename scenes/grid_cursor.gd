extends Node2D
class_name GridCursor

signal cell_selected(cell: Vector2i)

@export var grid: Grid
@export var test_label: Label

var grid_position: Vector2i = Vector2i.ZERO

func _process(_delta):
	global_position = get_global_mouse_position().snapped(Vector2(grid.tile_size, grid.tile_size))
	

func _input(event):
	if not event is InputEventMouse: return
	grid_position = grid.map_to_grid(get_global_mouse_position())
	test_label.text = "(%d, %d)" % [grid_position.x, grid_position.y]
	if event is InputEventMouseButton and event.is_pressed():
		cell_selected.emit(grid_position)
