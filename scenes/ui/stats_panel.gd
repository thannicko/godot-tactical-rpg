extends Panel
class_name StatsPanel

@onready var thumbnail = %Thumbnail
@onready var level_label = %LevelLabel
@onready var hp_label = %HPLabel
@onready var mana_label = %ManaLabel

var unit: Unit


func _ready():
	update_ui()
	

## Set the unit, this might be called before _ready()
func set_unit(new_unit: Unit) -> void:
	if unit:
		unit.stats_changed.disconnect(update_ui)
	unit = new_unit
	unit.stats_changed.connect(update_ui)

func update_ui() -> void:
	if not unit: return
	thumbnail.texture = unit.thumbnail
	level_label.text = "Level: %d" % unit.level
	hp_label.text = "HP: %s" % unit.health_component.status_string()
	mana_label.text = "Mana: %s" % unit.mana_component.status_string()
