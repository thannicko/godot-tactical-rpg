extends Node

@export var movement: GridMovement
@export var sprite: AnimatedSprite2D
@export var direction_sprite: Dictionary[Vector2, String] = {
	Vector2.LEFT: "left",
	Vector2.RIGHT: "right",
	Vector2.DOWN: "down",
	Vector2.UP: "up"
}

func _ready():
	movement.started.connect(_on_movement_started)
	movement.turned.connect(_on_unit_turned)

func _on_movement_started(dir: Vector2) -> void:
	if direction_sprite[dir] != sprite.animation or not sprite.is_playing():
		sprite.animation = direction_sprite[dir]
		sprite.play()

func _on_unit_turned(dir: Vector2) -> void:
	if direction_sprite[dir] != sprite.animation:
		sprite.animation = direction_sprite[dir]

func _process(_delta):
	if movement.queued_moves.is_empty():
		sprite.pause()
	
