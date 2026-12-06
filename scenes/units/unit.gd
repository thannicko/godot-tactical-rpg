extends Node2D
class_name Unit

signal dead()
signal stats_changed()
signal path_followed()

@export_group("Stats")
@export var alignment: UnitAlignment.Type = UnitAlignment.Type.NONE
@export var level: int = 1
@export var max_hp: int = 10
@export var max_mana: int = 5
@export var max_dmg: int = 3
@export var attack_range: int = 1

@export_group("Movement")
@export var walk_speed: int = 3
@export var move_range: int = 5
@export var can_move := false

@export_group("Art")
@export var sprites: SpriteFrames
@export var thumbnail: Texture2D

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var click_selector = $ClickSelector
@onready var path_follower = $PathFollower
@onready var grid_movement = $GridMovement
@onready var health_component = $HealthComponent
@onready var mana_component = $ManaComponent

var grid_position := Vector2i.ZERO
var direction := Vector2i.DOWN


func _ready() -> void:
	animated_sprite_2d.sprite_frames = sprites
	health_component.initialize(max_hp)
	mana_component.initialize(max_mana)
	click_selector.clicked.connect(EventBus.unit_clicked.emit.bind(self))
	grid_movement.done.connect(EventBus.unit_moved.emit)
	health_component.changed.connect(stats_changed.emit)
	mana_component.changed.connect(stats_changed.emit)
	health_component.depleted.connect(dead.emit)
	path_follower.path_followed.connect(path_followed.emit)

func follow(path: PackedVector2Array) -> void:
	path_follower.follow(path)
