extends CombatState

var movement: MovementRange

func entry() -> void:
	state_machine.tracker.doing(ActionsTracker.Type.MOVE)
	movement = state_machine.pathfinding.compute_movement_range(state_machine.active_unit)
	state_machine.walkable_highlighter.highlight(movement.cost_so_far.keys())
	state_machine.cursor.cell_selected.connect(_on_cell_selected)
	EventBus.action_requested.connect(end_turn_if_requested)

	
func process(_delta : float):
	var goal = state_machine.cursor.grid_position
	if movement.cost_so_far.has(goal):
		state_machine.found_path = state_machine.pathfinding.find_path_with_range(movement, state_machine.active_unit.grid_position, goal)
	else:
		state_machine.found_path.clear()
	state_machine.path_highlighter.highlight(state_machine.found_path)


func _on_cell_selected(_cell: Vector2i) -> void:
	if state_machine.found_path.is_empty():
		return
	state_machine.transition_to("Moving")


func end_turn_if_requested(type: ActionsTracker.Type) -> void:
	if type == ActionsTracker.Type.END_TURN:
		state_machine.tracker.did(ActionsTracker.Type.END_TURN)
		state_machine.transition_to("TurnEnd")


func exit() -> void:
	state_machine.walkable_highlighter.clear()
	state_machine.path_highlighter.clear()
	EventBus.action_requested.disconnect(end_turn_if_requested)
	state_machine.cursor.cell_selected.disconnect(_on_cell_selected)
	state_machine.tracker.did(ActionsTracker.Type.MOVE)
