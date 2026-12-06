extends Node
class_name StateMachine

signal on_state_changed(state_name: String)

var current_state: State

func _ready() -> void:
	await owner.ready
	for state: State in get_children():
		state.state_machine = self
	current_state = get_children().front() as State
	current_state.entry()


func _process(delta):
	current_state.process(delta)


func transition_to(state_name: String) -> void:
	if not has_node(state_name):
		return
	DebugLog.debug("Transitioned from %s to %s" % [current_state.name, state_name])
	current_state.exit()
	current_state = get_node(state_name) as State
	current_state.entry()
	on_state_changed.emit(state_name)
