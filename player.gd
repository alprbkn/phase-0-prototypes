extends Area2D

@export var speed: float = 300.0  # pixels per second

var screen_size: Vector2

func _ready() -> void:
	screen_size = get_viewport_rect().size

func _process(delta: float) -> void:
	var direction := Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	if direction.length() > 0:
		direction = direction.normalized()

	position += direction * speed * delta
	position = position.clamp(Vector2.ZERO, screen_size)

signal hit

func _on_area_entered(area: Area2D) -> void:
	hide()  # temporarily hide the player
	hit.emit()
	set_deferred("monitoring", false)  # stop detecting further collisions.
