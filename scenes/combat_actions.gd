extends HBoxContainer

@onready var action_buttons = {
	ActionsTracker.Type.MOVE: $MoveButton,
	ActionsTracker.Type.ATTACK: $AttackButton,
	ActionsTracker.Type.END_TURN: $EndTurnButton
}

func _ready():
	hide()
	for action in action_buttons.keys():
		var button = action_buttons[action] as Button
		button.pressed.connect(request_action.bind(action))
	EventBus.combat_started.connect(show_buttons)
	EventBus.action_status_changed.connect(update_buttons)

func show_buttons(_players: Array[Unit]):
	show()


func request_action(type: ActionsTracker.Type) -> void:
	EventBus.action_requested.emit(type)


func update_buttons(actions: Dictionary[ActionsTracker.Type, ActionsTracker.ActionStatus]) -> void:
	for action in actions.keys():
		if action_buttons.has(action):
			action_buttons[action].disabled = actions[action] != ActionsTracker.ActionStatus.NOT_DONE
