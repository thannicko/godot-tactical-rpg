extends StateMachine
class_name CombatStateMachine

@export var pathfinding: Pathfinding
@export var combat_service: CombatService
@export var walkable_highlighter: CellHighlighter
@export var path_highlighter: CellHighlighter
@export var units_highlighter: CellHighlighter
@export var cursor: GridCursor

var players: Array[Unit]
var enemies: Array[Unit]
var turn_order: Array[Unit]
var taken_turn: Array[Unit]
var active_unit: Unit

var tracker := ActionsTracker.new()
var round_counter: int = 1 # One-indexed counter
var found_path: PackedVector2Array
