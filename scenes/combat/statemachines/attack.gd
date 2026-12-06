extends CombatState

var attackable: Array[Vector2i]

func entry() -> void:
	state_machine.tracker.doing(ActionsTracker.Type.ATTACK)
	attackable = state_machine.combat_service.get_all_units_in_range(state_machine.active_unit)
	state_machine.units_highlighter.highlight(attackable)
	EventBus.unit_clicked.connect(_on_unit_clicked)
	EventBus.action_requested.connect(end_turn_if_requested)
	if attackable.is_empty():
		DebugLog.warning("Attempted to attack without any valid units in range!")
		state_machine.tracker.did(ActionsTracker.Type.ATTACK)
		state_machine.transition_to("WaitAction")


func _on_unit_clicked(unit: Unit) -> void:
	if unit.alignment == state_machine.active_unit.alignment:
		return
	var rng := RandomNumberGenerator.new()
	unit.health_component.deduct(rng.randi_range(1, unit.max_dmg))
	state_machine.tracker.did(ActionsTracker.Type.ATTACK)
	state_machine.transition_to("WaitAction")


func end_turn_if_requested(type: ActionsTracker.Type) -> void:
	if type == ActionsTracker.Type.END_TURN:
		state_machine.tracker.did(ActionsTracker.Type.END_TURN)
		state_machine.transition_to("TurnEnd")


func exit() -> void:
	state_machine.units_highlighter.clear()
	EventBus.action_requested.disconnect(end_turn_if_requested)
	EventBus.unit_clicked.disconnect(_on_unit_clicked)
