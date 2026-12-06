extends Control
class_name FadeInEffect


func _ready():
	get_parent().modulate.a = 0
	create_tween().tween_property(get_parent(), "modulate:a", 1.0, 0.5).set_trans(Tween.TRANS_SINE)
