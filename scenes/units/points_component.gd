extends Node
class_name PointsComponent

signal changed()
signal depleted()

@export var current_value: int
@export var max_value: int


func initialize(new_max_value: int) -> void:
	max_value = new_max_value
	current_value = max_value


func deduct(value: int) -> void:
	current_value = max(current_value - value, 0)
	changed.emit()
	if current_value == 0:
		depleted.emit()


func heal(value: int) -> void:
	current_value = min(current_value + value, max_value)
	changed.emit()


func status_string() -> String:
	return "%d/%d" % [current_value, max_value]
