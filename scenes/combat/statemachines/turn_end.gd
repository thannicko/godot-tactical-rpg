extends CombatState


func entry() -> void:
	state_machine.active_unit.z_index -= 1
	EventBus.combat_turn_ended.emit(state_machine.active_unit)
	state_machine.taken_turn.append(state_machine.turn_order.pop_front())
	if state_machine.turn_order.is_empty():
		EventBus.combat_round_ended.emit(state_machine.round_counter)
		start_new_round()
	state_machine.transition_to("PrepareTurn")

func start_new_round() -> void:
	state_machine.turn_order = state_machine.taken_turn.duplicate()
	state_machine.taken_turn.clear()
	state_machine.round_counter += 1
	EventBus.combat_round_start.emit(state_machine.round_counter)
	
