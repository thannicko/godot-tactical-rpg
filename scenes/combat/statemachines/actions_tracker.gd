extends RefCounted
class_name ActionsTracker

enum Type { MOVE, ATTACK, END_TURN }
enum ActionStatus { NOT_DONE, DOING, DONE } 

var actions: Dictionary[Type, ActionStatus] = {
	Type.MOVE: ActionStatus.NOT_DONE,
	Type.ATTACK: ActionStatus.NOT_DONE,
	Type.END_TURN: ActionStatus.NOT_DONE
}


func reset() -> void:
	for action in actions:
		actions[action] = ActionStatus.NOT_DONE
	EventBus.action_status_changed.emit(actions)


func doing(type: ActionsTracker.Type) -> void:
	if actions[type] == ActionStatus.NOT_DONE:
		actions[type] = ActionStatus.DOING
		EventBus.action_status_changed.emit(actions)


func did(type: ActionsTracker.Type) -> void:
	if type == ActionsTracker.Type.END_TURN:
		end_turn()
		EventBus.action_status_changed.emit(actions)
	elif actions[type] != ActionStatus.DONE:
		actions[type] = ActionStatus.DONE
		EventBus.action_status_changed.emit(actions)


func can_do(type: ActionsTracker.Type) -> bool:
	return actions[type] == ActionStatus.NOT_DONE


func all_spent() -> bool:
	for action in actions:
		if actions[action] != ActionStatus.DONE:
			return false
	return true


func end_turn() -> void:
	for action in actions:
		actions[action] = ActionStatus.DONE
