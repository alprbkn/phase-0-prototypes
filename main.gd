extends Node2D

const MOB_SCENE = preload("res://mob.tscn")

func _ready() -> void:
	pass  # nothing needed here for now, player already exists in the scene

func _on_mob_timer_timeout() -> void:
	var mob = MOB_SCENE.instantiate()

	# pick a random edge of the screen to spawn from
	var screen_size = get_viewport_rect().size
	var side = randi() % 4  # 0=top, 1=right, 2=bottom, 3=left
	var spawn_pos := Vector2.ZERO

	match side:
		0: spawn_pos = Vector2(randf_range(0, screen_size.x), 0)
		1: spawn_pos = Vector2(screen_size.x, randf_range(0, screen_size.y))
		2: spawn_pos = Vector2(randf_range(0, screen_size.x), screen_size.y)
		3: spawn_pos = Vector2(0, randf_range(0, screen_size.y))

	mob.global_position = spawn_pos
	mob.player = $Player
	mob.add_to_group("mobs")
	add_child(mob)


func _on_player_hit() -> void:
	$MobTimer.stop()
	get_tree().call_group("mobs", "queue_free")
	$GameOverLabel.visible = true
	print("Game Over!")
	
func _process(_delta: float) -> void:
	if $GameOverLabel.visible and Input.is_action_just_pressed("ui_accept"):
		get_tree().reload_current_scene()
