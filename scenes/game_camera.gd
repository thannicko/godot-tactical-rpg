extends Camera2D


func _ready():
	EventBus.combat_turn_started.connect(center_on)


func center_on(unit: Unit) -> void:
	reparent(unit)
	create_tween().tween_property(self, "position", Vector2.ZERO, 0.8).set_trans(Tween.TRANS_SINE)
