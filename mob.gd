extends Area2D

@export var speed: float = 150.0  # slower than player, so it's beatable

var player: Node2D = null  # we'll assign this from outside for now

func _process(delta: float) -> void:
	if player == null:
		return
	var direction := (player.global_position - global_position).normalized()
	global_position += direction * speed * delta
