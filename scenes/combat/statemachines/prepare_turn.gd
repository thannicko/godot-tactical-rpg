extends CombatState

func entry() -> void:
	state_machine.active_unit = state_machine.turn_order.front()
	state_machine.active_unit.z_index += 1
	state_machine.tracker.reset()
	EventBus.combat_turn_started.emit(state_machine.active_unit)
	state_machine.transition_to("WaitAction")
