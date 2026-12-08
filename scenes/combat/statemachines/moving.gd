extends CombatState


func entry() -> void:
	state_machine.active_unit.path_followed.connect(done)
	state_machine.active_unit.follow(state_machine.found_path)


func done() -> void:
	state_machine.transition_to("WaitAction")


func exit() -> void:
	state_machine.active_unit.path_followed.disconnect(done)
	state_machine.found_path.clear()
	state_machine.tracker.did(ActionsTracker.Type.MOVE)
