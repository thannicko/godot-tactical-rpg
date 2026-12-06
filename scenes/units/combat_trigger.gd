extends Area2D

@export var trigger_alignment: UnitAlignment.Type

func _ready():
	area_entered.connect(_on_trigger_area_entered)


func _on_trigger_area_entered(body: Node2D) -> void:
	if not body.get_parent() is Unit: return
	var unit = body.get_parent() as Unit
	if unit.alignment == trigger_alignment:
		EventBus.combat_area_triggered.emit(unit)
