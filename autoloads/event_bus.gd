extends Node

#region Unit

signal unit_clicked(unit: Unit)
signal unit_moved()

#endregion

#region Combat

signal combat_area_triggered(initiator: Unit)
signal combat_started(players: Array[Unit])
signal combat_turn_started(unit: Unit)
signal combat_turn_ended(unit: Unit)
signal combat_round_start(round_counter: int)
signal combat_round_ended(round_counter: int)
signal action_requested(type: ActionsTracker.Type)
signal action_status_changed(actions: Dictionary[ActionsTracker.Type, ActionsTracker.ActionStatus])

#endregion
