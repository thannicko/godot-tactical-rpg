extends Node

signal clicked()

@export var collision: CollisionObject2D

var hovered := false

func _ready():
	collision.mouse_entered.connect(_on_mouse_entered)
	collision.mouse_exited.connect(_on_mouse_exited)


func _input(event):
	if not hovered: return
	if not event is InputEventMouseButton: return
	if not (event as InputEventMouseButton).is_pressed(): return
	clicked.emit()


func _on_mouse_entered():
	hovered = true


func _on_mouse_exited():
	hovered = false
