extends CombatState

@export var combatants: Node

var initiatives := InitiativesCalculator.new()

func entry() -> void:
	EventBus.combat_area_triggered.connect(_on_combat_area_triggered)
	

func _on_combat_area_triggered(_unit: Unit) -> void:
	for unit: Unit in combatants.get_children():
		if unit.alignment == UnitAlignment.Type.FRIENDLY:
			state_machine.players.append(unit)
		else:
			state_machine.enemies.append(unit)
		unit.can_move = false
	state_machine.turn_order = initiatives.calculate(state_machine.players + state_machine.enemies)
	state_machine.transition_to("PrepareTurn")
	

func exit() -> void:
	EventBus.combat_started.emit(state_machine.players)
	EventBus.combat_area_triggered.disconnect(_on_combat_area_triggered)
