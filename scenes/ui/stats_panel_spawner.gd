extends Control

@export var stats_panel_scene: PackedScene


func _ready():
	EventBus.combat_started.connect(spawn_stats_for_player_units)
	

func spawn_stats_for_player_units(players: Array[Unit]) -> void:
	for i in range(0, players.size()):
		var scene = stats_panel_scene.instantiate() as StatsPanel
		scene.set_unit(players[i])
		add_child(scene)
		scene.position.x += i * scene.size.x
