extends CombatState

var actions_to_state = {
	ActionsTracker.Type.MOVE: "Move",
	ActionsTracker.Type.ATTACK: "Attack"
}


func entry() -> void:
	EventBus.action_status_changed.connect(check_actions)
	EventBus.action_requested.connect(attempt_action)


func check_actions(_actions: Dictionary[ActionsTracker.Type, ActionsTracker.ActionStatus]) -> void:
	if state_machine.tracker.all_spent():
		state_machine.transition_to("TurnEnd")


func attempt_action(type: ActionsTracker.Type) -> void:
	if type == ActionsTracker.Type.END_TURN:
		state_machine.tracker.did(ActionsTracker.Type.END_TURN)
	elif state_machine.tracker.can_do(type):
		state_machine.transition_to(actions_to_state[type])


func exit() -> void:
	EventBus.action_status_changed.disconnect(check_actions)
	EventBus.action_requested.disconnect(attempt_action)
